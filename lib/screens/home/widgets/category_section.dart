import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  final int selected;
  final List<Map<String, dynamic>> categories;
  final Function(int)? onSelect;

  const CategorySection({
    super.key,
    required this.selected,
    required this.categories,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(categories.length, (i) {
            return GestureDetector(
              onTap: () => onSelect?.call(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 90,
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      (categories[i]['colors'] as List<Color>)[0].withOpacity(
                        selected == i ? .9 : .6,
                      ),
                      (categories[i]['colors'] as List<Color>)[1],
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: selected == i
                      ? [
                          BoxShadow(
                            color: (categories[i]['colors'] as List<Color>)[1]
                                .withOpacity(.4),
                            blurRadius: 10,
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Text(
                    categories[i]['title'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
