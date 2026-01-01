import 'package:flutter/material.dart';
import '../Core/Resources/My_colors.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({
    super.key,
    required this.orderNumber,
    required this.orderPrice,
  });

  final String orderNumber;
  final String orderPrice;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: AppColor.mycolor,
              child: Image.asset(
                "assets/images/shopping_basket_24px.png",
                width: 22,
                height: 22,
              ),
            ),
            title: Text("Order #$orderNumber"),
            trailing: Text(
              "\$$orderPrice",
              style: TextStyle(
                color: AppColor.mycolor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

      ],
    );
  }

}
