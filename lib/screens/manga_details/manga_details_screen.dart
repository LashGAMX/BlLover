import 'package:bl_verse/screens/manga_details/widgets/chapter_list.dart';
import 'package:flutter/material.dart';
import 'widgets/header_image.dart';
import 'widgets/info_card.dart';
import 'widgets/image_gallery.dart';
import 'widgets/chapter_list.dart';
import 'widgets/bottom_action_button.dart';

class MangaDetailsScreen extends StatelessWidget {
  const MangaDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// 🔹 SCROLL
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Imagen superior
                HeaderImage(),

                /// Información principal
                InfoCard(),

                SizedBox(height: 20),

                /// 🔹 Galería de imágenes
                ImageGallery(),

                SizedBox(height: 20),

                /// 🔹 Capítulos
                ChaptersList(),

                const SizedBox(height: 120), // espacio para botón fijo
              ],
            ),
          ),

          /// 🔹 Botón inferior fijo
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomActionButton(),
          ),
        ],
      ),
    );
  }
}
