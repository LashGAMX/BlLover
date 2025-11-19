import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {

  final int selected;
  final Function(int)? onSelect;

  const CategorySection({
    super.key,
    required this.selected,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ["Mangas", "Manwha", "Manhua"];
    final colors = [Colors.orange, Colors.purple, Colors.blue];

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
                      colors[i].withOpacity(selected == i ? .9 : .6),
                      colors[i]
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: selected == i
                      ? [BoxShadow(color: colors[i].withOpacity(.4), blurRadius: 10)]
                      : [],
                ),
                child: Center(
                  child: Text(
                    categories[i],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
