import 'package:flutter/material.dart';
import 'widgets/favorite_manwha_card.dart';

class FavoriteManwhaScreen extends StatelessWidget {
  const FavoriteManwhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Mis favoritos",
          style: TextStyle(
            color: Color(0xFF1A237E),
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFFD500F9)),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 16),
        children: const [
          FavoriteManwhaCard(
            title: "BJ Alex",
            imagePath: "assets/images/img_demo.png",
            status: "FINALIZADO",
            rating: "4.5",
            author: "Lezhin, Minwha",
            tags: ["Manga", "+50 cap"],
          ),
          FavoriteManwhaCard(
            title: "Rojo, blanco y sangre azul",
            imagePath: "assets/images/img_demo.png",
            status: "FINALIZADO",
            rating: "4.3",
            author: "Casey McQuiston",
            tags: ["Pelicula"],
          ),
          FavoriteManwhaCard(
            title: "Heartstopper",
            imagePath: "assets/images/img_demo.png",
            status: "EN EMISIÓN",
            rating: "4.2",
            author: "Alice Oseman",
            tags: ["Manga", "+50 cap"],
          ),
        ],
      ),
    );
  }
}
