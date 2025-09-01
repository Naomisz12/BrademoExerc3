import 'package:flutter/material.dart';

class Aula3Ex1 extends StatelessWidget {
  const Aula3Ex1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Flutter is Fun!",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Container(
          color: Colors.red,
          width: 100,
          height: 100,
          padding: const EdgeInsets.all(8.0),
          child: const Text("Hi Mom 🐣"),
        ),
      ),
    );
  }
}
