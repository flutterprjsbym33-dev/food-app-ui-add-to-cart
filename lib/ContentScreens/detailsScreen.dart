import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/Cart.dart';
import 'package:food/ContentScreens/Provider/Provider.dart';
import 'package:food/Intro+auth/AuthService.dart';
import 'package:food/Intro+auth/SignUpPage.dart';

import 'package:food/colors/AppColors.dart';
import 'package:provider/provider.dart';

class DetailsScreen extends StatelessWidget {
   var  image;
   var  title;
  var  rating;
  var  price;
  var  time;
  var calories;
  var discription;

  DetailsScreen({
    required this.image,
    required this.title,
    required this.rating,
    required this.price,
    required this.time,
    required this.calories,
    required this.discription

  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top image area with arc at bottom
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(image),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  // top row (back + fav)
                  Positioned(
                    top: 8,
                    left: 8,
                    right: 12,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Image.asset('assets/images/back.png', height: 40),
                        ),
                        Image.asset('assets/images/fav_icon.png', height: 45),
                      ],
                    ),
                  ),

                  // arc image at bottom (will overlap the container bottom edge)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/arc.png',
                      fit: BoxFit.fitWidth,
                      width: double.infinity,
                      // optionally give a height if you want to control the arc size:
                      // height: 80,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25,),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title,style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                  Card(
                    child: Row(
                      children: [
                        Card(

                            child: Icon(Icons.remove)),
                        SizedBox(width: 4,),
                        Text('1'),
                        SizedBox(width: 4,),
                        Card(
                          color: AppColors.green,
                            child: Icon(Icons.add,))

                      ],
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [

                  Text('\$${price}',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),)
                ],
              ),
            ),

            Container(
              height: 70,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                     Row(    //1st row
                       children: [
                         Image.asset('assets/images/time_color.png',height: 25,),
                         SizedBox(width: 5,),
                         Text('$time',style: TextStyle(fontSize: 20),)
                       ],
                     ),
                      Row(    //2nd row
                        children: [
                          Image.asset('assets/images/star.png',height: 25,),
                          SizedBox(width: 5),
                          Text('$rating',style: TextStyle(fontSize: 20),)
                        ],
                      ),
                      Row(    //3rd row
                        children: [
                          Image.asset('assets/images/flame.png',height: 25,),
                          SizedBox(width: 5,),
                          Text('$calories',style: TextStyle(fontSize: 20))
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 12,),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Details',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
                    SizedBox(height: 5,),
                    Text(discription,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)
              
                  ],
                ),
              
              ),
            ),

            SizedBox(height: 20,),
            GestureDetector(
              onTap: ()
              {
                final user = authServices.value.currentUser; // or FirebaseAuth.instance.currentUser

                if (user != null) {
                  final cart = Provider.of<CartProvider>(context, listen: false);
                  cart.addToCart({
                    'title':title,
                    'image':image,
                    'time':time,
                    'discription':discription,
                    'calories':calories,
                    'rating':rating,
                    'quantity':1,
                    'price':price,
                    'date':DateTime.timestamp()

                  });

                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Item Added to Cat'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.blue,
                  duration: Duration(seconds: 2),));
                  

                } else {
                  // not signed in -> go to signup/login screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SignupPage()),
                  );
                }






              },
              child: Container(

                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)
                  ),
                  color: AppColors.green,
                  child: Row(


                    children: [

                      Card(

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text(textAlign: TextAlign.center,'\$${price}',style: TextStyle(fontSize: 20),),
                        ),
                      ),
                      SizedBox(width: 55,),

                      Text('Add to Cart',style: TextStyle(fontSize: 20,color: Colors.white),),
                      SizedBox(width: 74,),

                      Card(

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Icon(Icons.shopping_cart_rounded,color: Colors.black,size: 30,)),
                        ),



                    ],
                  ),
                ),
              ),
            )

            // The rest of the page content goes here; make it scrollable if needed


          ],
        ),
      ),
    );
  }
}
