import 'dart:convert';
import 'dart:typed_data';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'package:uuid/uuid.dart';
import 'package:image/image.dart' as img;
import 'package:archive/archive.dart';
import '../../models/submission_draft.dart';

String _getStableUuid(String tagId) {
  return const Uuid().v5('6ba7b811-9dad-11d1-80b4-00c04fd430c8', 'nexfaculty://tag/$tagId');
}

Future<String> saveFilesToDownloads({
  required SubmissionDraft draft,
  required Map<String, dynamic> jsonPayload,
  required Map<String, Uint8List> rasterCache,
  required Map<String, Uint8List> webCache,
}) async {
  // Create timestamp
  final now = DateTime.now();
  final timestamp = "${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_"
      "${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}";

  final prefixPath = "NexFacultyDocs/$timestamp";

  final Archive archive = Archive();

  // 1. Add artifacts.json
  final jsonString = const JsonEncoder.withIndent('  ').convert(jsonPayload);
  final jsonBytes = utf8.encode(jsonString);
  archive.addFile(ArchiveFile('$prefixPath/artifacts.json', jsonBytes.length, jsonBytes));

  // Group tags to match final preview structure
  final Map<String, List<dynamic>> groupedTags = {};
  for (final tag in draft.tags) {
    groupedTags.putIfAbsent(tag.id, () => []).add(tag);
  }

  // Find page numbers containing at least one single-page tag
  final Set<int> singlePageNumbers = {};
  for (final entry in groupedTags.entries) {
    final regions = entry.value;
    if (regions.length == 1) {
      singlePageNumbers.add(regions.first.source.pageNumber);
    }
  }

  // 2. Process and add complete page images to archive
  for (final pageNum in singlePageNumbers) {
    String? filePath;
    for (final tag in draft.tags) {
      if (tag.source.pageNumber == pageNum) {
        filePath = tag.source.filePath;
        break;
      }
    }
    if (filePath == null && draft.uploadedFiles.isNotEmpty) {
      filePath = draft.uploadedFiles.first;
    }
    if (filePath == null) continue;

    final isPdf = filePath.toLowerCase().endsWith('.pdf');
    final rasterKey = '${filePath}_${pageNum - 1}';

    Uint8List? pageBytes;
    if (isPdf) {
      pageBytes = rasterCache[rasterKey];
    } else {
      pageBytes = webCache[filePath];
    }

    if (pageBytes == null) continue;

    try {
      final decoded = img.decodeImage(pageBytes);
      final Uint8List pngBytes;
      if (decoded != null) {
        pngBytes = Uint8List.fromList(img.encodePng(decoded));
      } else {
        pngBytes = pageBytes;
      }

      // Add PNG to archive
      archive.addFile(ArchiveFile('$prefixPath/processed/page_$pageNum.png', pngBytes.length, pngBytes));

      // Add Base64 text to archive
      final base64Str = base64Encode(pngBytes);
      final txtBytes = utf8.encode(base64Str);
      archive.addFile(ArchiveFile('$prefixPath/processed/page_$pageNum.txt', txtBytes.length, txtBytes));
    } catch (e) {
      print('Error saving complete page $pageNum: $e');
    }
  }

  // 3. Process and add merged tag images to archive
  for (final entry in groupedTags.entries) {
    final tagId = entry.key;
    final regions = entry.value;
    if (regions.length <= 1) continue;

    final baseUuidStr = _getStableUuid(tagId);
    final List<img.Image> croppedSegments = [];

    for (final tag in regions) {
      final isPdf = tag.source.filePath.toLowerCase().endsWith('.pdf');
      final rasterKey = '${tag.source.filePath}_${tag.source.pageNumber - 1}';

      Uint8List? pageBytes;
      if (isPdf) {
        pageBytes = rasterCache[rasterKey];
      } else {
        pageBytes = webCache[tag.source.filePath];
      }

      if (pageBytes == null) continue;

      try {
        final decoded = img.decodeImage(pageBytes);
        if (decoded != null) {
          final x = (tag.region.x * decoded.width).round().clamp(0, decoded.width - 1);
          final y = (tag.region.y * decoded.height).round().clamp(0, decoded.height - 1);
          final w = (tag.region.width * decoded.width).round().clamp(1, decoded.width - x);
          final h = (tag.region.height * decoded.height).round().clamp(1, decoded.height - y);

          final cropped = img.copyCrop(decoded, x: x, y: y, width: w, height: h);
          croppedSegments.add(cropped);
        }
      } catch (e) {
        print('Error cropping segment for tag $tagId: $e');
      }
    }

    if (croppedSegments.isEmpty) continue;

    try {
      final targetWidth = croppedSegments.first.width;
      final List<img.Image> resizedSegments = [];
      int totalHeight = 0;

      for (final seg in croppedSegments) {
        if (seg.width == targetWidth) {
          resizedSegments.add(seg);
          totalHeight += seg.height;
        } else {
          final aspect = seg.width / seg.height;
          final targetHeight = (targetWidth / aspect).round();
          final resized = img.copyResize(seg, width: targetWidth, height: targetHeight);
          resizedSegments.add(resized);
          totalHeight += targetHeight;
        }
      }

      final mergedImage = img.Image(width: targetWidth, height: totalHeight);
      int currentY = 0;
      for (final seg in resizedSegments) {
        img.compositeImage(mergedImage, seg, dstX: 0, dstY: currentY);
        currentY += seg.height;
      }

      final mergedPng = Uint8List.fromList(img.encodePng(mergedImage));

      // Add PNG to archive
      archive.addFile(ArchiveFile('$prefixPath/processed/$baseUuidStr.png', mergedPng.length, mergedPng));

      // Add Base64 text to archive
      final base64Str = base64Encode(mergedPng);
      final txtBytes = utf8.encode(base64Str);
      archive.addFile(ArchiveFile('$prefixPath/processed/$baseUuidStr.txt', txtBytes.length, txtBytes));
    } catch (e) {
      print('Error merging crop $baseUuidStr: $e');
    }
  }

  // Zip and trigger single download
  final zipBytes = ZipEncoder().encode(archive);
  final blob = html.Blob([zipBytes], 'application/zip');
  final blobUrl = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: blobUrl)
    ..setAttribute('download', 'NexFacultyDocs_$timestamp.zip')
    ..click();
  html.Url.revokeObjectUrl(blobUrl);

  return 'Downloads/NexFacultyDocs_$timestamp.zip';
}
