import 'package:flutter/material.dart';
import 'package:real_project/Feature/Switch.dart';
import 'package:real_project/Login.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    const secondrycolor = 0xff804F1E;
    const mycolor = 0xffFF5E00;

    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),
        title: Text("Profile" , style: TextStyle(
          color: Color(0xffFF5E00),
          fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 59,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.person , color: Color(secondrycolor),size: 30,),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text("Edit Profile" , style: TextStyle(color: Color(secondrycolor) ,fontWeight: FontWeight.bold , fontSize: 18),),
                ),
                Spacer(),
                Icon(Icons.keyboard_arrow_right , color: Color(secondrycolor),size: 30 ,)
              ],
            ),
          ),
          SizedBox(height: 33,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.vpn_key , color: Color(secondrycolor),size: 30,),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text("Change Password" , style: TextStyle(color: Color(secondrycolor) ,fontWeight: FontWeight.bold , fontSize: 18),),
                ),
                Spacer(),
                Icon(Icons.keyboard_arrow_right , color: Color(secondrycolor),size: 30 ,)
              ],
            ),
          ),
          SizedBox(height: 33,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.card_giftcard_sharp , color: Color(secondrycolor),size: 30,),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text("My Cards" , style: TextStyle(color: Color(secondrycolor) ,fontWeight: FontWeight.bold , fontSize: 18),),
                ),
                Spacer(),
                Icon(Icons.keyboard_arrow_right , color: Color(secondrycolor),size: 30 ,)
              ],
            ),
          ),
          SizedBox(height: 32,),
          Container(
            alignment: Alignment.centerLeft,
              padding:EdgeInsetsGeometry.only(left: 20),
              child: Text("App Setting" , style: TextStyle(color: Color(mycolor),fontWeight:FontWeight.bold , fontSize: 22),)),
          SizedBox(height: 32,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.notifications , color: Color(secondrycolor),size: 30,),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text("Notification" , style: TextStyle(color: Color(secondrycolor) ,fontWeight: FontWeight.bold , fontSize: 18),),
                ),
                Spacer(),
                MySwitch()
              ],
            ),
          ),
          SizedBox(height: 33,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.g_translate_outlined , color: Color(secondrycolor),size: 30,),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text("Launguge" , style: TextStyle(color: Color(secondrycolor) ,fontWeight: FontWeight.bold , fontSize: 18),),
                ),
                Spacer(),
                Text("English" , style: TextStyle(color: Color(secondrycolor)  , fontSize: 16),),
                Icon(Icons.keyboard_arrow_right , color: Color(secondrycolor),size: 30 ,)
              ],
            ),
          ),
          SizedBox(height: 33,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: (){
                Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder:
                        (context) {
                      return Login();
                    }
                    )
                );


              },
              child: Row(
                children: [
                  Icon(Icons.logout , color: Color(secondrycolor),size: 30,),
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text("Log Out" , style: TextStyle(color: Color(secondrycolor) ,fontWeight: FontWeight.bold , fontSize: 18),),
                  ),
                ],
              ),
            ),
          ),


        ],
      ),
    );
  }
}
