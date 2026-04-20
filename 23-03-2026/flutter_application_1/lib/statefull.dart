import 'package:flutter/material.dart';

class Statefull extends StatefulWidget {
  const Statefull({super.key});

  @override
  State<Statefull> createState() => _StatefullState();
}

class _StatefullState extends State<Statefull> {
  int count = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  void decrement() {
    setState(() {
      count--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.teal,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Count: $count",
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: increment, child: const Text("Increase")),

            const SizedBox(height: 10),

            ElevatedButton(onPressed: decrement, child: const Text("Decrease")),
          ],
        ),
      ),
    );
  }
}
