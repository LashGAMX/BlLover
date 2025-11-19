import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              blurRadius: 12,
              color: Colors.black12,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Título + Rating
            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Pintor Nocturno",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber),
                    SizedBox(width: 4),
                    Text("4.5"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            const Text("Lezhin, Mamá pato",
                style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 8),

            const Text("Etiquetas: faudal, tokio",
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
