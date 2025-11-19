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
      ],
    );
  }
}
