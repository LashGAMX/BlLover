import 'package:bl_verse/screens/favorite_manwha/favorite_manwha_screen.dart';
import 'package:bl_verse/screens/home/home_screen.dart';
import 'package:bl_verse/screens/notification/notification_screen.dart';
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
            _icon(context, Icons.home_outlined, 0),
            _icon(context, Icons.bookmark_border, 1),

            const SizedBox(width: 40),

            _icon(context, Icons.notifications_none, 2),
            _icon(context, Icons.person_outline, 3),
          ],
        ),
      ),
    );
  }

  Widget _icon(BuildContext context, IconData icon, int index) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        if (index == 0) {
          // Home - Go back to root or do nothing if already there
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else if (index == 1) {
          // Favorites
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FavoriteManwhaScreen(),
            ),
          );
        } else if (index == 2) {
          // Notifications
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NotificationScreen()),
          );
        } else if (index == 3) {
          // Profile - Placeholder
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Perfil: Próximamente")));
        }

        onTap?.call(index);
      },
      child: Icon(
        icon,
        size: 28,
        color: isSelected ? const Color(0xFF70089A) : Colors.grey,
      ),
    );
  }
}
