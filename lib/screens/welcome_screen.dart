import 'package:bl_verse/screens/home/home_screen.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// ⭐ 1. IMAGEN DE FONDO + DEGRADADO ⭐
        Positioned.fill(
          child: Image.asset(
            'assets/images/fondo_login.png',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Color(0xFF6A0198),
                  Color(0xFF8203B1),
                  Color(0x692D2D2D),
                ],
                stops: [0.0, 0.176, 1.0],
              ),
            ),
          ),
        ),

        /// ⭐ 2. CONTENIDO ⭐
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                'Hola',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                ),
              ),

              SizedBox(height: 20),

              Text(
                "Bienvenidx",
                style: TextStyle(
                  fontSize: 50,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                ),
              ),

              SizedBox(height: 20),

              Text(
                "BL lover",
                style: TextStyle(
                  fontSize: 50,
                  color: Color(0xFFEF1AEB),
                  decoration: TextDecoration.none,
                ),
              ),

              SizedBox(height: 20),

              Text(
                "Presiona ingresar y goza gratis de una larga lista de títulos de mangas, manwhas, etc.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                ),
              ),

              SizedBox(height: 100),

              /// ⭐ BOTÓN ⭐
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  },
                  style: ButtonStyle(
                    backgroundColor:
                        MaterialStatePropertyAll(Color(0xFFFF00EB)),
                    padding: MaterialStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 100, vertical: 20),
                    ),
                    shape: MaterialStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                    ),
                  ),
                  child: Text(
                    "Ingresar",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

            ],
          ),
        ),
      ],
    );
  }
}
