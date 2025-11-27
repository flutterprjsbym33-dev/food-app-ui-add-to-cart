import 'package:flutter/material.dart';
import 'package:food/ContentScreens/Home.dart';

class IntroScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(

          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/background_intro.png',
                height: 350,
                // fills whole screen
                alignment: Alignment.topCenter,
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [

                  SizedBox(height: 120,),
                  Text(textAlign: TextAlign.center , 'BurgerHouse',style: TextStyle(fontSize: 55,
                      color:  Color(0xFF003580) ,fontWeight: FontWeight.w800),),
                  SizedBox(height: 15,),

                  Image.asset('assets/images/logo.png',height: 300,),
                  SizedBox(height: 40,),
                  Text('Delivers For You',style: TextStyle(fontSize: 35,color:  Color(0xFF003580),fontWeight: FontWeight.w900),)

                ],
              ),
            ),

            // Foreground content
            Column(
              mainAxisAlignment: MainAxisAlignment.end, // puts button at bottom
              children: [
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>HomeScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      child: Text(
                        'Get Started',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
