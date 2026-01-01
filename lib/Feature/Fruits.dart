import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Fruits extends StatelessWidget {
  const Fruits({super.key , required this.photo , required this.content , required this.price});
  final String photo ;
  final String content ;
  final String price ;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 150,
          height: 185,
          margin:EdgeInsetsDirectional.symmetric(horizontal: 9),
          decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                spreadRadius: 0.5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(

            children: [
              Expanded(child: Image.asset(photo),),
              Text(content, style: TextStyle(color: Color(0xff6D3805) , fontSize: 15 , fontWeight: FontWeight.bold),),
              SizedBox(height: 2  ,),
              Text("1kgprice" , style: TextStyle(color: Color(0xff929292) , fontSize: 12 ,)),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.only( top: 13 , bottom: 13, right: 25, left: 25),
                child: Row(
                  children: [
                    Text("\$${price}" , style: TextStyle(color: Color(0xffFF5E00) , fontSize: 15 , fontWeight: FontWeight.bold),),
                    Spacer(),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 12,
                      child: Center(child: Icon(Icons.add ,color: Colors.white,)),
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
