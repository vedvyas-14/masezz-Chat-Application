import 'package:flutter/material.dart';
import 'package:massez/services/auth.dart';

class onBoarding extends StatefulWidget {
  const onBoarding({super.key});

  @override
  State<onBoarding> createState() => _onBoardingState();
}

class _onBoardingState extends State<onBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: 
        Column(
          children: [
              Image.asset("Image/onboard.png"),
              SizedBox(height: 20.0,),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Text("Chat with your friends online even if you have other better working apps!", 
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold ),
                ),
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Text("I made it. Use it.", 
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 18.0,
                  fontWeight: FontWeight.w500 ),
                ),
              ),
              SizedBox(height: 30,
              ),
              GestureDetector(
                onTap: (){
                  AuthMethods().signInWithGoogle(context);
                },
                child: Container(
                  margin: EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Material(
                    elevation: 5.0,
                    borderRadius: BorderRadius.circular(25),
                  child: Container(
                      height: 75,
                      padding: EdgeInsets.only(
                        top: 8.0, left: 30.0, bottom:8.0
                        ),
                      width: MediaQuery.of(context).size.width ,
                      decoration: BoxDecoration(
                        color: Color(0xff703eff),borderRadius: BorderRadius.circular(25),
                        
                      ),
                      child: 
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        Image.asset(
                          "Image/search.png",
                           height: 50,
                            width: 50,
                            fit: BoxFit.cover,
                        ),
                    
                        SizedBox(height: 20.0,width: 10.0),
                        Text("Sign in karo google se", 
                        textAlign: TextAlign.center,
                        style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.0,
                        fontWeight: FontWeight.w500 ),
                       ),
                      ]
                    ),
                    ),
                  ),
                ),
              ),
           ],
          )
        )
    );
  }
}