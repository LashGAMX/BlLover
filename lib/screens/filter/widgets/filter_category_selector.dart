import 'package:flutter/material.dart';

class FilterCategorySelector extends StatefulWidget {
  const FilterCategorySelector({super.key});

  @override
  State<FilterCategorySelector> createState() => _FilterCategorySelectorState();
}

class _FilterCategorySelectorState extends State<FilterCategorySelector> {
  final List<String> _categories = [
    "Mangas",
    "Manwha",
    "Manhua",
    "AU",
    "Anime",
    "Peliculas",
    "Webtoon",
    "Libro",
    "Comic",
  ];
  String _selectedCategory = "Mangas";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Seleccionar categoria",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF1A237E),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: _categories.map((category) {
            final isSelected = _selectedCategory == category;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
              },
              child: Container(
                width: 100,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFFF8A80) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.grey.shade200,
                  ),
                  boxShadow: [
                    if (!isSelected)
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                  ],
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
