import 'package:flutter/material.dart';
import 'package:real_project/Category.dart';
import 'package:real_project/Feature/CatItem.dart';
import 'package:real_project/Feature/Fruits.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    const mycolor = 0xffFF5E00;
    const radiuslenght = 45.0;
    List<String> photos = ["assets/images/fruit.png" ,
      "assets/images/Group (1).png" ,
      "assets/images/Shrimp.png" ,
      "assets/images/Vector.png"
    ];
    List<String>  content = ["Fruits" , "Sea Food" ,  "shrimp","Juice"  ];
    List<Color> backcolor =[Color(0xffEDD0FF),Color(0xffFFD9BA) ,Color(0xffFACCCC),Color(0xffEDD0FF)];

    // strat last section
    List<String> fruitsPhots = ["assets/images/purepng1.png","assets/images/banana.png", "assets/images/purepng1.png","assets/images/purepng1.png","assets/images/banana.png"];
    List<String> FruitsName = ["Red Apple" , "Banana" ,"Red Apple","Banana" ];
    List<String> FruitsPrice = ["4.99" , "5.99" ,"6.99","7.99" ];


    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 10,),
          Container(
            margin:EdgeInsets.all(20) ,
              child: Image.asset("assets/images/dish.png" ,)
          ),
          SizedBox(height: 24,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text("Category" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 22 , fontWeight: FontWeight.bold),),
                Spacer(),
                //
                GestureDetector(
                  onTap: (){
                    Navigator.of(context).push(
                        MaterialPageRoute(builder:
                            (context){
                          return Category();
                        }
                        ));
                  },
                    child: Text("See All" ,style: TextStyle(color: Color(0xffFF5E00) , fontSize: 18 , ))),
              ],
            ),
          ),
          SizedBox(height: 23,),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection:
              Axis.horizontal,
              itemCount: photos.length,
              itemBuilder: (context , index)=>CategoryItem(
                  photo: photos[index],
                  backcolor: backcolor[index],
                  content: content[index]
              ),
            ),
          ) ,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text("Popular Meals" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 22 , fontWeight: FontWeight.bold),),
                Spacer(),
                //
                Text("See All" ,style: TextStyle(color: Color(0xffFF5E00) , fontSize: 18 , )),
              ],
            ),
          ),
          SizedBox(height: 20,),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal ,
              itemCount: photos.length,
              itemBuilder: (context , index)=>Fruits(
                  photo: fruitsPhots[index],
                  content: FruitsName[index],
                  price: FruitsPrice[index]
              ),
            ),
          )
        ],
      ),
    );
  }
}

