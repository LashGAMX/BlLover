import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;

  const BottomNavBar({super.key, required this.currentIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      child: BottomAppBar(
        height: 70,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            _icon(Icons.home_outlined, 0),
            _icon(Icons.bookmark_border, 1),

            const SizedBox(width: 40),

            _icon(Icons.notifications_none, 2),
            _icon(Icons.person_outline, 3),
          ],
        ),
      ),
    );
  }

  Widget _icon(IconData icon, int index) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap?.call(index),
      child: Icon(
        icon,
        size: 28,
        color: isSelected ? Color(0xFF70089A) : Colors.grey,
      ),
    );
  }
}
