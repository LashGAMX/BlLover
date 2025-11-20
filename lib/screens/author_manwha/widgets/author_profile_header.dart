import 'package:flutter/material.dart';

class AuthorProfileHeader extends StatelessWidget {
  const AuthorProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              "assets/images/img_demo.png", // Placeholder
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Minwha",
          style: TextStyle(
            fontSize: 24,
            color: Color(0xFF1A237E), // Dark Blue
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
