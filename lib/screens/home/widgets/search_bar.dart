import 'package:flutter/material.dart';

class AppSearchBar extends StatelessWidget {
  final Function(String)? onChanged;

  const AppSearchBar({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade100,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 10),

          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Encuentra un título",
                hintStyle: TextStyle(color: Colors.grey),
              ),
            ),
          ),

          Icon(Icons.tune_rounded, color: Colors.grey.shade600),
        ],
      ),
    );
  }
}
