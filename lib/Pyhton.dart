import 'package:flutter/material.dart';
import 'package:jm26_4a/phyton_menu.dart';
import 'package:jm26_4a/profile.dart';

class Pyhton extends StatefulWidget {
  const Pyhton({super.key});

  @override
  State<Pyhton> createState() => _Pyhton();
}

class _Pyhton extends State<Pyhton> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/It.png',
              width: 500,
              height: 250,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 50),

            const Text(
              'Welcome to ITez.com',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 40,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const phyton_menu(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: const Text('Learn Now!'),
            ),
          ],
        ),
      ),
    );
  }
}
