import 'package:bl_verse/screens/manga_details/manga_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:bl_verse/screens/home/widgets/tag_chip.dart';

class PopularTitleCard extends StatelessWidget {
  const PopularTitleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250, // Altura fija para el scroll horizontal
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5, // Número de items dummy
        padding: const EdgeInsets.only(left: 16), // Padding inicial
        itemBuilder: (context, index) {
          return Container(
            width: 300, // Ancho fijo de cada card
            margin: const EdgeInsets.only(right: 16), // Espacio entre cards
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MangaDetailsScreen()),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black12,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    /// 🔥 IMAGEN + BADGES SUPERIORES
                    SizedBox(
                      child: Stack(
                        children: [
                          Container(color: Colors.amber),
                          SizedBox(
                            width: double.infinity,
                            height: 160,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Image.asset(
                                "assets/images/img_demo.png",
                                fit: BoxFit.none,
                                cacheHeight: 400,
                              ),
                            ),
                          ),

                          /// FINALIZADO (izquierda) + ⭐ (derecha)
                          Positioned(
                            top: 10,
                            left: 10,
                            right: 10,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TagChip(
                                  text: "FINALIZADO",
                                  color: Colors.green,
                                ),
                                Row(
                                  children: const [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 18,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "4.5",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 4,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// 🔥 CONTENIDO
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// TÍTULO + TAGS (alineados derecha)
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  "Pintor Nocturno",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Row(
                                children: const [
                                  TagChip(text: "Manga", color: Colors.pink),
                                  SizedBox(width: 6),
                                  TagChip(text: "25 cap", color: Colors.blue),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            "Lezhin, Mamá pato",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
