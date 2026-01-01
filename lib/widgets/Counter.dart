import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key, required this.fruitKilo});
  final String fruitKilo;

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // minus
        GestureDetector(
          onTap: () {
            if (counter > 1) {
              setState(() {
                counter--;
              });
            }
          },
          child: const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.white,
            child: Icon(Icons.remove, color: Color(0xff6D3805)),
          ),
        ),

        const SizedBox(width: 12),

        // number
        Text(
          "$counter",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xff6D3805),
          ),
        ),

        const SizedBox(width: 12),

        // plus
        GestureDetector(
          onTap: () {
            setState(() {
              counter++;
            });
          },
          child: const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.white,
            child: Icon(Icons.add, color: Color(0xff6D3805)),
          ),
        ),
      ],
    );
  }
}
