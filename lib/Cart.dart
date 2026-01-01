import 'package:flutter/material.dart';

import 'Feature/CartItem.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});


  @override
  Widget build(BuildContext context) {
    final List<String> FruitName = ["RedApple","Banana","Orange"];
    final List<String> photos = ["assets/images/Group.png",
    "assets/images/3.png",
      "assets/images/purepng1.png"];

    final List<String> cartNumber = [ "160 \$","500 \$","360 \$"];
    final bool showBackButton;


    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox.shrink(),
        title: Text(
          "Cart",
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: photos.length,
                itemBuilder: (context, index) => CartItem(
                  fruitname: FruitName[index],
                  fruitPhoto: photos[index],
                  fruitKilo: cartNumber[index],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFF5E00)
                  )
                  ,
                  child: const Text(
                    "Checkout",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,

                    ),
                  ),
                ),
              ),
            ),
          ],
        )


    );
  }
}
