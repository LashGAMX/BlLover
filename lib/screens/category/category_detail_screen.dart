import 'package:bl_verse/screens/favorite_manwha/widgets/favorite_manwha_card.dart';
import 'package:flutter/material.dart';
import 'widgets/category_header.dart';

class CategoryDetailScreen extends StatefulWidget {
  final int initialCategoryIndex;
  final List<Map<String, dynamic>> categories;

  const CategoryDetailScreen({
    super.key,
    required this.initialCategoryIndex,
    required this.categories,
  });

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialCategoryIndex;
    _pageController = PageController(initialPage: widget.initialCategoryIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentCategory = widget.categories[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          CategoryHeader(
            title: currentCategory['title'],
            gradientColors: currentCategory['colors'],
            totalCategories: widget.categories.length,
            currentIndex: _currentIndex,
          ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.categories.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                // In a real app, you would filter items based on the category (widget.categories[index])
                return ListView(
                  padding: const EdgeInsets.only(top: 16),
                  children: const [
                    FavoriteManwhaCard(
                      title: "Yarichin bitch club",
                      imagePath: "assets/images/img_demo.png",
                      status: "FINALIZADO",
                      rating: "4.5",
                      author: "Tanaka Ogeretsu",
                      tags: ["Manga", "25 cap"],
                    ),
                    FavoriteManwhaCard(
                      title: "Por tu culpa no puedo",
                      imagePath: "assets/images/img_demo.png",
                      status: "FINALIZADO",
                      rating: "4.3",
                      author: "Sumiya Zeniko",
                      tags: ["Manga", "40 cap"],
                    ),
                    FavoriteManwhaCard(
                      title: "Happy of the End",
                      imagePath: "assets/images/img_demo.png",
                      status: "HIATUS",
                      rating: "4.2",
                      author: "Tanaka Ogeretsu",
                      tags: ["Manga"],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
