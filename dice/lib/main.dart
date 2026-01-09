import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String activeDice = 'assets/images/dice-1.png';
  void rollDice() {
    setState(() {
      var dice = Random().nextInt(6) + 1;
      activeDice = 'assets/images/dice-$dice.png';
      print(activeDice);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Color(0xFF2196F3), // Blue
                Color(0xFF4CAF50), // Green
              ],
            )
          ),
           
          child: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset(
        activeDice,
        width: 200, // ปรับขนาดตามต้องการ
      ),
      const SizedBox(height: 20),
      TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          padding: const EdgeInsets.all(16.0),
        ),
        onPressed: rollDice,
        child: const Text(
          "Roll Dice",
          style: TextStyle(color: Colors.black),
        ),
      ),
    ],
  ),
),

      ),
      
    )
    );
  }

  
}
