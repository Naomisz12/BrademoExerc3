import 'package:flutter/material.dart';

class Aula3Ex2 extends StatelessWidget {
  const Aula3Ex2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Home Page",
          style: TextStyle(fontSize: 35, color: Colors.black),
        ),
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const Text(
              "Hello, World!",
              style: TextStyle(color: Colors.lightBlueAccent, fontSize: 30),
            ),
            const SizedBox(
              height: 150,
            ),
            TextButton(
                style: TextButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {},
                child: const Text(
                  "Button",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                )),
          ],
        ),
      ),
    );
  }
}
