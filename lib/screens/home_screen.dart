import 'package:flutter/material.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String emotion = "спокоен";
  String mood = "5/10";
  String action = "скучает";

  bool isEating = false;
  bool isDrinking = false;
  bool isSleeping = false;
  bool hasEaten = false;

  void feedCat() {
    if (isEating || isDrinking || isSleeping) return;

    setState(() {
      isEating = true;
      emotion = "радость";
      action = "ест";
    });

    Timer(const Duration(seconds: 3), () {
      setState(() {
        isEating = false;
        hasEaten = true;
        mood = "8/10";
        action = "ждёт воду";
      });
    });
  }

  void giveWater() {
    if (isDrinking || isSleeping) return;

    setState(() {
      isDrinking = true;
      action = "пьёт";
    });

    Timer(const Duration(seconds: 3), () {
      setState(() {
        isDrinking = false;
        isSleeping = true;
        mood = "10/10";
        emotion = "счастлив";
        action = "спит";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4E1FF),
      appBar: AppBar(
        title: const Text("Мой кот"),
        backgroundColor: const Color(0xFF9D4EDD),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Эмоция: $emotion", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 8),
                Text("Настроение: $mood", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 8),
                Text("Дело: $action", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 40),

                if (!hasEaten)
                  ElevatedButton(
                    onPressed: feedCat,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B2CBF),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      "Покормить",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  )
                else if (hasEaten && !isSleeping)
                  ElevatedButton(
                    onPressed: giveWater,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      "Дать воды",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
              ],
            ),

            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                if (isSleeping)
                  Image.asset('assets/sleep.png', height: 250)
                else
                  Image.asset('assets/cat.png', height: 250),

                if (isEating)
                  Image.asset('assets/feed.png', height: 80)
                else if (isDrinking)
                  Image.asset('assets/water.png', height: 80),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
