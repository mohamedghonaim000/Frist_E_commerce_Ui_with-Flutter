import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key , required this.photo , required this.backcolor , required this.content});
  final String photo;
  final Color backcolor;
  final String content;


  @override
  Widget build(BuildContext context) {
    const mycolor = 0xffFF5E00;
    const radiuslenght = 45.0;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            CircleAvatar(
                radius: radiuslenght,
                backgroundColor: backcolor,
                child: Center(
                  child: Image.asset(photo,
                    fit: BoxFit.contain,
                    width: 70,
                    height: 70,
                  ),
                )
            ),
            SizedBox(height: 17,),
            Text(content,
              style: TextStyle(color: Color(0xff6D3805), fontSize: 15),
            )

          ],

        )
    );
  }
  }
