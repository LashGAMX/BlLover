import 'package:flutter/material.dart';

class TitleSection extends StatelessWidget {
  final String? title;
  final String? conter;
  final VoidCallback? onTap;

  const TitleSection({
    super.key,
    required this.title,
    required this.conter,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$title",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text("Total (${conter})", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
