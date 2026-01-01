import 'package:flutter/material.dart';
import 'package:real_project/Feature/Orderitem.dart';

class Order extends StatelessWidget {
  const Order({super.key});

  @override
  Widget build(BuildContext context) {
    const mycolor = 0xFFFF5E00;
    const secondry = 0xff6D3805;

    List<String> orderNumber = ["100", "101", "102"];
    List<String> orderPrice = ["700", "800", "900"];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "Orders",
            style: TextStyle(
              color: Color(mycolor),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: Icon(
            Icons.arrow_back_ios,
            color: Color(mycolor),
          ),
          bottom: TabBar(
            tabs: const [
              Tab(text: 'Ongoing'),
              Tab(text: 'History'),
            ],
            indicatorColor: Color(mycolor),
            labelStyle: TextStyle(
              color: Color(mycolor),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Color(secondry),
            ),
          ),
        ),

        body: TabBarView(
          children: [
            ListView.builder(
              itemCount: orderNumber.length,
              itemBuilder: (context, index) => OrderItem(
                orderNumber: orderNumber[index],
                orderPrice: orderPrice[index],
              ),
            ),
            ListView.builder(
              itemCount: orderNumber.length,
              itemBuilder: (context, index) => OrderItem(
                orderNumber: orderNumber[index],
                orderPrice: orderPrice[index],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
