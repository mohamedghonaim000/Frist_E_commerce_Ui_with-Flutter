import 'package:flutter/material.dart';
import 'package:real_project/widgets/Counter.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.fruitname,
    required this.fruitPhoto,
    required this.fruitKilo,
  });

  final String fruitname;
  final String fruitPhoto;
  final String fruitKilo;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,

      background: Container(
        alignment: Alignment.centerRight, // صحّحنا
        padding: const EdgeInsets.only(right: 15), // صحّحنا
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              children: [
                Image.asset(
                  fruitPhoto,
                  width: 60,
                  height: 60,
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fruitname,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff6D3805),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Counter(fruitKilo: fruitKilo),
                      ),
                    ],
                  ),
                ),

                Text(
                  fruitKilo,
                  style: const TextStyle(
                    color: Color(0xff6D3805),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}