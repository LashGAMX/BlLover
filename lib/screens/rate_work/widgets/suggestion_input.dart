import 'package:flutter/material.dart';

class SuggestionInput extends StatelessWidget {
  const SuggestionInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const TextField(
        maxLines: null,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText:
              "Gustas que añadamos algún titulo\nagrégalo en esta sección",
          hintStyle: TextStyle(color: Colors.black26),
        ),
      ),
    );
  }
}
