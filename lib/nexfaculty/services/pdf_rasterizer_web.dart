import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
// ignore: avoid_web_libraries_in_flutter
import 'dart:js' as js;

/// Calls the browser's renderPdfPageToDataUrl JS function and returns PNG bytes.
Future<Uint8List?> rasterizePdfPage(Uint8List pdfBytes, int pageIndex, {double scale = 2.0}) async {
  final completer = Completer<String?>();

  try {
    // dart:js automatically converts Uint8List → JS Uint8Array
    final jsPromise = js.context.callMethod('renderPdfPageToDataUrl', [
      pdfBytes,
      pageIndex,
      scale,
    ]);

    jsPromise.callMethod('then', [
      js.allowInterop((dynamic result) => completer.complete(result as String?)),
    ]);
    jsPromise.callMethod('catch', [
      js.allowInterop((dynamic _) => completer.complete(null)),
    ]);
  } catch (e) {
    return null;
  }

  final dataUrl = await completer.future;
  if (dataUrl == null || !dataUrl.startsWith('data:image/png;base64,')) return null;

  final base64 = dataUrl.split(',').last;
  return base64Decode(base64);
}
