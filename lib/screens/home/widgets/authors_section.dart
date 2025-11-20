import 'package:bl_verse/screens/author_manwha/author_manwha_screen.dart';
import 'package:flutter/material.dart';

class AuthorsSection extends StatelessWidget {
  const AuthorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 70,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: List.generate(
              8,
              (i) => Padding(
                padding: const EdgeInsets.only(right: 12),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AuthorManwhaScreen(),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(30),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=${i + 1}",
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
