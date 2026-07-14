// Conditional import facade.
// Picks the web implementation on Flutter Web, stub otherwise.
export 'web_pdf_viewer_stub.dart'
    if (dart.library.html) 'web_pdf_viewer_web.dart';
