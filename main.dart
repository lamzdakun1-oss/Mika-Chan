
import 'package:flutter/material.dart';

void main() {
  runApp(const MikaApp());
}

class MikaApp extends StatelessWidget {
  const MikaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mika-Chan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
        ),
        useMaterial3: true,
      ),
      home: const MikaHome(),
    );
  }
}

class MikaHome extends StatelessWidget {
  const MikaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F3FF),
      appBar: AppBar(
        title: const Text(
          'Mika-Chan 💜',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple.shade100,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 65,
                backgroundColor: Color(0xFFE1BEE7),
                child: Icon(
                  Icons.favorite,
                  size: 75,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Hai! Aku Mika 💜',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Hmph! Akhirnya kamu datang juga~',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              const Text(
                'Mika-Chan siap menemanimu!',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
