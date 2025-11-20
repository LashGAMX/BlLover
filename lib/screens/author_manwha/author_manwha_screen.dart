import 'package:flutter/material.dart';
import 'widgets/author_profile_header.dart';
import 'widgets/author_work_card.dart';

class AuthorManwhaScreen extends StatelessWidget {
  const AuthorManwhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1A237E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Autor",
          style: TextStyle(
            color: Color(0xFF1A237E),
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthorProfileHeader(),
            const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 24),
            const AuthorWorkCard(
              title: "BJ Alex",
              rating: "4.5",
              imagePath: "assets/images/img_demo.png",
            ),
            const AuthorWorkCard(
              title: "Love or Hate",
              rating: "4.2",
              imagePath: "assets/images/img_demo.png",
            ),
          ],
        ),
      ),
    );
  }
}
