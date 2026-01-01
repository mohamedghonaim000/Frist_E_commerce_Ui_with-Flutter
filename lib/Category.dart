import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    const mycolor = 0xffFF5E00;
    const radiuslenght = 50.0;
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: Color(mycolor),
          ),
        ),
        title: Text("Category" , style: TextStyle(
          color: Color(mycolor),
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child :Column(
          children: [


            Padding(
              padding: const EdgeInsets.all(20),

              child: TextFormField(
                decoration: InputDecoration(
                  fillColor: Color(0xffF3F3F3),
                  filled: true,
                  prefixIcon: Icon(Icons.search , color: Color(0xff6D3805),),
                  hintText:"Search",
                  hintStyle: TextStyle(
                      color: Color(0xff6D3805),
                      fontSize: 16
                  ),
                  disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5)
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffEDD0FF),
                          child: Center(
                            child: Image.asset("assets/images/fruit.png",
                              fit: BoxFit.contain,
                              width: 70,
                              height: 70,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Fruits" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFFD9BA),
                          child: Center(
                            child: Image.asset("assets/images/pumpkin.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Vegtabels" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFACCCC),
                          child: Center(
                            child: Image.asset("assets/images/Group.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Meat" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  )
                ],
              ),

            ),
            SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFBC1BD),
                          child: Center(
                            child: Image.asset("assets/images/Group (1).png",
                              fit: BoxFit.contain,
                              width: 70,
                              height: 70,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Fruits" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFFE299),
                          child: Center(
                            child: Image.asset("assets/images/Shrimp.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Sea Food" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffD3E5C4),
                          child: Center(
                            child: Image.asset("assets/images/Vector.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Juice" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  )
                ],
              ),

            ),
            SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFBC1BD),
                          child: Center(
                            child: Image.asset("assets/images/Group (1).png",
                              fit: BoxFit.contain,
                              width: 70,
                              height: 70,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Fruits" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFFE299),
                          child: Center(
                            child: Image.asset("assets/images/Shrimp.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Sea Food" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffD3E5C4),
                          child: Center(
                            child: Image.asset("assets/images/Vector.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Juice" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  )
                ],
              ),

            ),
            SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFBC1BD),
                          child: Center(
                            child: Image.asset("assets/images/Group (1).png",
                              fit: BoxFit.contain,
                              width: 70,
                              height: 70,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Fruits" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffFFE299),
                          child: Center(
                            child: Image.asset("assets/images/Shrimp.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Sea Food" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  ),
                  SizedBox(width: 22,),
                  Column(
                    children: [
                      CircleAvatar(
                          radius: radiuslenght,
                          backgroundColor: Color(0xffD3E5C4),
                          child: Center(
                            child: Image.asset("assets/images/Vector.png",
                              fit: BoxFit.contain,
                              width: 60,
                              height: 60,
                            ),
                          )
                      ),
                      SizedBox(height: 17,),
                      Text("Juice" , style: TextStyle(color: Color(0xff6D3805) , fontSize: 15),)

                    ],
                  )
                ],
              ),

            ),


          ],
        ),
      ),
    );
  }
}
