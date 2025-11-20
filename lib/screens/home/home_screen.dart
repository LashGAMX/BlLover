import 'package:bl_verse/components/title_section.dart';
import 'package:bl_verse/screens/category/category_detail_screen.dart';
import 'package:bl_verse/screens/category/category_screen.dart';
import 'package:bl_verse/screens/home/widgets/authors_section.dart';
import 'package:bl_verse/screens/home/widgets/category_section.dart';
import 'package:bl_verse/screens/home/widgets/popular_title_card.dart';
import 'package:bl_verse/screens/home/widgets/search_bar.dart';
import 'package:bl_verse/screens/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'widgets/bottom_nav.dart';
import 'widgets/fab_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = ""; // ← texto que el usuario escribe en búsqueda
  int selectedCategory = 0; // ← índice de categoría seleccionada
  int currentIndex = 0; // ← para bottom nav

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        "title": "Manga",
        "colors": [const Color(0xFFFF8A80), const Color(0xFFE65100)],
      },
      {
        "title": "Manwha",
        "colors": [const Color(0xFFFF4081), const Color(0xFF7B1FA2)],
      },
      {
        "title": "Manhua",
        "colors": [const Color(0xFF448AFF), const Color(0xFF00BCD4)],
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// BARRA DE BÚSQUEDA —— ahora con callback
              AppSearchBar(
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),
              TitleSection(title: "Títulos populares", conter: "10"),
              // CardPopular(),
              PopularTitleCard(),

              SizedBox(height: 25),
              TitleSection(
                title: "Categoria",
                conter: "9",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategoryScreen(),
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
              CategorySection(
                selected: selectedCategory,
                categories: categories,
                onSelect: (index) {
                  setState(() => selectedCategory = index);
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
              ),

              SizedBox(height: 25),
              TitleSection(title: "Autores", conter: "56"),
              SizedBox(height: 10),
              AuthorsSection(),

              // const SizedBox(height: 120),
            ],
          ),
        ),
      ),

      /// BOTÓN CENTRAL
      floatingActionButton: FabButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      /// NAVBAR —— ahora con estado
      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (i) {
          setState(() => currentIndex = i);
          print("Navegaste a index: $i");
        },
      ),
    );
  }
}
