import 'dart:typed_data';

/// Stub for non-web platforms.
Future<Uint8List?> rasterizePdfPage(Uint8List pdfBytes, int pageIndex, {double scale = 2.0}) async {
  return null; // Not needed on native platforms — use SfPdfViewer.file directly
}
