import 'package:flutter/material.dart';

class FilterRatingSelector extends StatefulWidget {
  const FilterRatingSelector({super.key});

  @override
  State<FilterRatingSelector> createState() => _FilterRatingSelectorState();
}

class _FilterRatingSelectorState extends State<FilterRatingSelector> {
  int _rating = 4;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Calificación",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF1A237E),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: List.generate(5, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _rating = index + 1;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.star,
                    size: 32,
                    color: index < _rating
                        ? Colors.amber
                        : Colors.grey.shade300,
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
