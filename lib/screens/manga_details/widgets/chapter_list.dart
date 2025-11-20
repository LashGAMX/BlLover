import 'package:bl_verse/screens/read_manwha/read_manwha_screen.dart';
import 'package:flutter/material.dart';

class ChaptersList extends StatelessWidget {
  const ChaptersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Capítulos",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text("Ver todos (100)", style: TextStyle(color: Colors.purple)),
            ],
          ),
          const SizedBox(height: 10),

          /// Lista dummy
          ...List.generate(3, (i) {
            return ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReadManwhaScreen()),
                );
              },
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  "assets/images/img_demo.png",
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text("Capítulo ${i + 1}"),
              subtitle: const Text(
                "Lorem ipsum dolor sit amet consectetur...",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Text("Páginas ${10 + i * 3}"),
            );
          }),
        ],
      ),
    );
  }
}
