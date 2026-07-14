import 'dart:typed_data';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';

/// Renders a PDF from raw bytes using the browser's built-in PDF renderer
/// via an iframe with a blob URL.
class WebPdfViewer extends StatefulWidget {
  final Uint8List bytes;
  const WebPdfViewer({super.key, required this.bytes});

  @override
  State<WebPdfViewer> createState() => _WebPdfViewerState();
}

class _WebPdfViewerState extends State<WebPdfViewer> {
  late final String _viewId;
  String? _blobUrl;

  @override
  void initState() {
    super.initState();
    _viewId = 'pdf-blob-viewer-${DateTime.now().microsecondsSinceEpoch}';
    _registerView();
  }

  void _registerView() {
    final blob = html.Blob([widget.bytes], 'application/pdf');
    _blobUrl = html.Url.createObjectUrlFromBlob(blob);
    final blobUrl = _blobUrl!;

    ui_web.platformViewRegistry.registerViewFactory(_viewId, (int id) {
      return html.IFrameElement()
        ..src = blobUrl
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%';
    });
  }

  @override
  void dispose() {
    if (_blobUrl != null) html.Url.revokeObjectUrl(_blobUrl!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewId);
  }
}
