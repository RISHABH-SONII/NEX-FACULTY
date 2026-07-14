// Conditional import facade for PDF rasterization.
// On Flutter Web uses pdf.js via JS interop; stub on native platforms.
export 'pdf_rasterizer_stub.dart'
    if (dart.library.html) 'pdf_rasterizer_web.dart';
