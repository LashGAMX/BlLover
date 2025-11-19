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
              Text("Capítulos",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("Ver todos (100)", style: TextStyle(color: Colors.purple)),
            ],
          ),
          const SizedBox(height: 10),

          /// Lista dummy
          ...List.generate(3, (i) {
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey.shade200,
                child: Text("${i + 1}"),
              ),
              title: Text("Capítulo ${i + 1}"),
              subtitle: const Text(
                "Lorem ipsum dolor sit amet consectetur...",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Text("Páginas 12"),
            );
          })
        ],
      ),
    );
  }
}
