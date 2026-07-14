import 'dart:typed_data';
import 'package:flutter/material.dart';

/// Stub implementation — throws an error if called on non-web.
/// Use only inside a [kIsWeb] guard.
class WebPdfViewer extends StatelessWidget {
  final Uint8List bytes;
  const WebPdfViewer({super.key, required this.bytes});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('WebPdfViewer is only supported on Flutter Web.'));
  }
}
