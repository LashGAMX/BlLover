import 'package:flutter/material.dart';

class TitleSection extends StatelessWidget {

  final String? title;
  final String? conter;

  const TitleSection ({super.key,  required this.title, required this.conter});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text( "$title",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text("Total (${conter})", style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
