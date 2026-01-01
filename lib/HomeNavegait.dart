
import 'package:flutter/material.dart';
import 'package:real_project/Cart.dart';
import 'package:real_project/Category.dart';
import 'package:real_project/Home.dart';
import 'package:real_project/Logo.dart';
import 'package:real_project/Order.dart';
import 'package:real_project/Setting.dart';
import 'package:flutter_svg/flutter_svg.dart';


class Homenavegait extends StatefulWidget {
  const Homenavegait({super.key});

  @override
  State<Homenavegait> createState() => _HomenavegaitState();

}

class _HomenavegaitState extends State<Homenavegait> {
  int currentIndex=0;
  List<Widget> Screens = [
    Home(),
    Category(),
    Cart(),
    Order(),
    Setting()

  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(

        type: BottomNavigationBarType.fixed,
        elevation: 20,
        selectedFontSize: 16,
        unselectedFontSize: 12,
        currentIndex: currentIndex,
        onTap: (value)=>setState(() {
          currentIndex=value;
        }),
        selectedItemColor: Color(0xffFF5E00),
        unselectedItemColor: Color(0xff6D3805),
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home) , label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.category) , label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart) , label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite) , label: "Favourit"),
          BottomNavigationBarItem(icon: Icon(Icons.person) , label: "Account"),

        ],

      ),
      body:Screens[currentIndex],
    ) ;
  }
}
