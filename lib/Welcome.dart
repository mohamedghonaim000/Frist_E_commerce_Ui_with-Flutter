import 'package:flutter/material.dart';
import 'package:real_project/Login.dart';
import 'package:real_project/SignUp.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // the welcome image
          Padding(
            padding: const EdgeInsets.only(top:81 ,left:23 ),

            child: Image.asset("assets/images/Illustration.png", width: 329 , height: 362,),
          ),
          SizedBox(height: 32,),
          Text("Welcome To Our App" ,style: TextStyle(color: Color(0XFF7F4E1D) , fontSize: 20),),
          SizedBox(height: 32,),
          Text("Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour ",textAlign: TextAlign.center ,style: TextStyle(color: Color(0XFF7F4E1D) , fontSize: 18 ,),),
          SizedBox(height: 46,),

          // start sign uo button
          Center(
            child: ElevatedButton(
              onPressed: (){
                Navigator.of(context).push(
                    MaterialPageRoute(builder:
                        (context){
                      return Login();
                    }
                    ));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF5E00),
                fixedSize: Size(343, 50),
              )
               ,child:
              Text("Sign In" , style: TextStyle(color: Colors.white, fontSize: 17),)
              , ),
          ),
          // end sign up buton
          SizedBox(height: 16,),
          // start sign in button
          Center(
            child: ElevatedButton(onPressed: (){
              Navigator.of(context).push(
                  MaterialPageRoute(builder:
                      (context){
                    return Signup();
                  }
                  ));
            },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                fixedSize: Size(343, 50),
                side: BorderSide(
                  width: 2,
                  color: Color(0xffFF5E00)
                )
              )
              ,child:
              Text("Sign Up" , style: TextStyle(color: Color(0xffFF5E00), fontSize: 17),)
              , ),
          ),
          // end sign in button

        ],
      ),
    );
  }
}
