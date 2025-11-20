import 'package:bl_verse/screens/home/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';
import 'widgets/notification_item.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _currentIndex = 2; // Notification index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading:
            false, // Hide back button if using bottom nav
        title: const Text(
          "Notificación",
          style: TextStyle(
            color: Color(0xFF1A237E),
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 8),
        children: const [
          NotificationItem(
            title: "¿No eres mi tipo?",
            subtitle: "Actualización",
            date: "5:30 am",
            type: NotificationType.newRelease,
          ),
          NotificationItem(
            title: "Nueva versión 1.0",
            subtitle: "Actualiza la nueva versión",
            date: "6:30 pm",
            type: NotificationType.update,
          ),
          NotificationItem(
            title: "Liveta",
            subtitle: "Actualización",
            date: "Yesterday",
            type: NotificationType.newRelease,
          ),
          NotificationItem(
            title: "Placebo",
            subtitle: "Nuevo",
            date: "Yesterday",
            type: NotificationType.newRelease,
          ),
          NotificationItem(
            title: "La espada y la flor",
            subtitle: "Actualización",
            date: "26/05/2019",
            type: NotificationType.newRelease,
          ),
          NotificationItem(
            title: "Las circunstancias de",
            subtitle: "Actualización",
            date: "26/05/2019",
            type: NotificationType.newRelease,
          ),
          NotificationItem(
            title: "Aviso de comunidad",
            subtitle: "Echa un vistazo a telegram",
            date: "26/05/2019",
            type: NotificationType.announcement,
          ),
          NotificationItem(
            title: "Mad Place",
            subtitle: "Nuevo",
            date: "25/05/2019",
            type: NotificationType.newRelease,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          // Handle navigation if needed, or just update state if this is a root screen replacement
          // For now, assuming push behavior from Home, but if we want it to act like a tab:
          if (index == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          }
          // Other cases...
        },
      ),
    );
  }
}
