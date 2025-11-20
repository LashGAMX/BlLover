import 'package:flutter/material.dart';
import 'widgets/manwha_viewer.dart';

class ReadManwhaScreen extends StatefulWidget {
  const ReadManwhaScreen({super.key});

  @override
  State<ReadManwhaScreen> createState() => _ReadManwhaScreenState();
}

class _ReadManwhaScreenState extends State<ReadManwhaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C), // Dark background
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E2C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Capitulo 15", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: const ManwhaViewer(
        url: 'https://cdn.syncfusion.com/content/pdf/pdf-succinctly.pdf',
      ),
    );
  }
}
