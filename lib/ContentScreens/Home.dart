import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/Cart.dart';
import 'package:food/ContentScreens/Category.dart';
import 'package:food/ContentScreens/FirstRow.dart';
import 'package:food/ContentScreens/FoodItems.dart';
import 'package:food/ContentScreens/MyProfile.dart';
import 'package:food/Intro+auth/AuthService.dart';
import 'package:food/Intro+auth/SignUpPage.dart';
import 'package:food/colors/AppColors.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() {
    return _HomeScreen();
  }
}

class _HomeScreen extends State<HomeScreen> {
  var selectedIndex = 0;

  List<String> images = [
    'assets/images/btn_1.png',
    'assets/images/btn_2.png',
    'assets/images/btn_3.png',
    'assets/images/btn_4.png',
    'assets/images/btn_5.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 55,
        color: AppColors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(images.length, (index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                  onBottomTap(context, index);

                });
              },
              child: Container(
                height: 55,
                width: 80,
                padding: EdgeInsets.all(10),
                color: selectedIndex == index ? AppColors.grey : null,
                child: Image.asset(images[index], height: 30),
              ),
            );
          }),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 25),
            FirstRow(), // stays fixed
            SizedBox(height: 10),

            // Scrollable area
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 5,),
                    SizedBox(height: 25,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(textAlign: TextAlign.left,'Categories',style: TextStyle(fontSize: 20),),
                      ],
                    ),),
                    SizedBox(height: 2,),
                    Category(),

                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Food For you',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    SizedBox(height: 5),

                    // ✅ Make FoodItems take remaining space in scroll
                    FoodItems(),
                    ],
                )

                  // ✅ Make sure Category has a height




              ),
            ),
          ],
        ),
      ),
    );
  }
}

void onBottomTap(BuildContext context, int index)
{
   switch(index)
       {
     case 0:
       Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
       break;

     case 1: if(authServices.value.currentUser==null)Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupPage()));
       else Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
     break;
     case 4: Navigator.push(context, MaterialPageRoute(builder: (context)=>MyProfile()));
     break;
   }
}
