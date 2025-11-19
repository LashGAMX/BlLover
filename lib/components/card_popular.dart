import 'package:flutter/material.dart';

class CardPopular extends StatelessWidget {
  const CardPopular({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/img_demo.png"),
          fit: BoxFit.none,
        ),
      ),
      child: Container(
        height: 50,
        
        color: Colors.red.withOpacity(0.8),
      ),
    );
    
  }
}