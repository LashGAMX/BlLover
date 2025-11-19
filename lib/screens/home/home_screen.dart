import 'package:bl_verse/components/card_popular.dart';
import 'package:bl_verse/components/title_section.dart';
import 'package:bl_verse/screens/home/widgets/category_section.dart';
import 'package:flutter/material.dart';
import 'widgets/search_bar.dart';
import 'widgets/popular_title_card.dart';
import 'widgets/authors_section.dart';
import 'widgets/bottom_nav.dart';
import 'widgets/fab_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String query = "";        // ← texto que el usuario escribe en búsqueda
  int selectedCategory = 0; // ← índice de categoría seleccionada
  int currentIndex = 0;     // ← para bottom nav

  @override
  Widget build(BuildContext context) {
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
                onChanged: (value) {
                  setState(() => query = value);
                  print("Buscando: $query");
                },
              ),

              const SizedBox(height: 25),
              TitleSection(title: "Títulos populares", conter: "10"),
              // CardPopular(),
              PopularTitleCard(),
              
              SizedBox(height: 25),
              TitleSection(title: "Categoria", conter: "9"),
              SizedBox(height: 10),
              CategorySection(
                selected: selectedCategory,
                onSelect: (index) {
                  setState(() => selectedCategory = index);
                  print("Categoría seleccionada: $index");
                },
              ),

              SizedBox(height: 25),
              TitleSection(title: "Categoria", conter: "9"),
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
