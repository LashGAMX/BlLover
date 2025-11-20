import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class ManwhaViewer extends StatefulWidget {
  final String url;

  const ManwhaViewer({super.key, required this.url});

  @override
  State<ManwhaViewer> createState() => _ManwhaViewerState();
}

class _ManwhaViewerState extends State<ManwhaViewer> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SfPdfViewer.network(
      widget.url,
      key: _pdfViewerKey,
      enableDoubleTapZooming: true,
      enableTextSelection: false,
      pageLayoutMode: PdfPageLayoutMode.continuous,
    );
  }
}
