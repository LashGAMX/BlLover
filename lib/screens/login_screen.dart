import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
  
        FondoLogin(),
      
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 100),
          child: Column(
            children: const [
              Image(
                image: AssetImage('assets/images/logo.png'),
              ),
              SizedBox(height: 100),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: null, 
                  style: ButtonStyle(
                    backgroundColor: MaterialStatePropertyAll(Color.fromARGB(82, 255, 255, 255)),
                    padding: MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
                    shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16))
                    )),
                  ),
                  child: Text('Google', style: TextStyle(fontSize: 20, color: Colors.white))),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
class FondoLogin extends StatelessWidget {
  const FondoLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// 1. IMAGEN DE FONDO
        Positioned.fill(
          child: Image.asset(
            'assets/images/fondo_login.png',
            fit: BoxFit.fitHeight,      // La altura completa entra en pantalla
            alignment: Alignment.center,
          ),
        ),

        /// 2. DEGRADADO ENCIMA DE LA IMAGEN
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Color(0xFF6A0198),   // stop 0
                  Color(0xFF8203B1),   // stop 0.176
                  Color(0x692D2D2D),   // stop 1 con opacidad
                ],
                stops: [0.0, 0.176, 1.0],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

