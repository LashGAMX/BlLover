import 'package:bl_verse/screens/category/category_detail_screen.dart';
import 'package:flutter/material.dart';
import 'widgets/category_card.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {
      "title": "Manga",
      "colors": [Color(0xFFFF8A80), Color(0xFFE65100)],
    },
    {
      "title": "Manwha",
      "colors": [Color(0xFFFF4081), Color(0xFF7B1FA2)],
    },
    {
      "title": "Manhua",
      "colors": [Color(0xFF448AFF), Color(0xFF00BCD4)],
    },
    {
      "title": "AU",
      "colors": [Color(0xFF009688), Color(0xFF4CAF50)],
    },
    {
      "title": "Anime",
      "colors": [Color(0xFFFF9800), Color(0xFFE91E63)],
    },
    {
      "title": "Películas",
      "colors": [Color(0xFF7E57C2), Color(0xFFEC407A)],
    },
    {
      "title": "Libro",
      "colors": [Color(0xFF40C4FF), Color(0xFF536DFE)],
    },
    {
      "title": "Comic",
      "colors": [Color(0xFFFFAB91), Color(0xFFF4511E)],
    },
  ];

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
          "Category",
          style: TextStyle(
            color: Color(0xFF1A237E),
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1A237E)),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return CategoryCard(
            title: category['title'],
            gradientColors: category['colors'],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CategoryDetailScreen(
                    initialCategoryIndex: index,
                    categories: categories,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
