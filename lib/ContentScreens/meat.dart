import 'dart:math';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/colors/AppColors.dart';

class HotDog extends StatefulWidget {
  @override
  State<HotDog> createState() {
    return _HotDog();

  }



}

class _HotDog extends State<HotDog>{
  List<Map<String,dynamic>> burgerList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadPizza();
  }



  void loadPizza()
  {
    DatabaseReference dbRef = FirebaseDatabase.instance.ref('Foods');

    dbRef.onValue.listen((event){

      var data = event.snapshot.value;

      if(data is List)
      {

        List<Map<String,dynamic>> tempPizza = [];
        List<Map<String,dynamic>> tempBurger = [];
        List<Map<String,dynamic>> tempChicken = [];
        List<Map<String,dynamic>> tempSushi = [];
        List<Map<String,dynamic>> tempMeat = [];
        List<Map<String,dynamic>> hotDog = [];


        for(var item in data)
        {

          if(item['CategoryId']=='0')
          {

            var image = item['ImagePath'];
            print('Image loaded: $image');

            var title = item['Title'];
            var price = item['Price'];
            var rating = item['Star'];
            var discription = item['Description'];
            var calories = item['Calorie'];
            var time = item['TimeValue'];


            tempPizza.add({
              'image':image,
              'title':title,
              'price':price,
              'discription':discription,
              'calories':calories,
              'rating':rating,
              'time':time

            });




          }
          else if(item['CategoryId']=='1')
          {
            var image = item['ImagePath'];
            var title = item['Title'];
            var price = item['Price'];
            var rating = item['Star'];
            var discription = item['Description'];
            var calories = item['Calorie'];
            var time = item['TimeValue'];


            tempBurger.add({
              'image':image,
              'title':title,
              'price':price,
              'discription':discription,
              'calories':calories,
              'rating':rating,
              'time':time

            });


          }
          else{
            if(item['CategoryId']=='2')
            {
              var image = item['ImagePath'];
              var title = item['Title'];
              var price = item['Price'];
              var rating = item['Star'];
              var discription = item['Description'];
              var calories = item['Calorie'];
              var time = item['TimeValue'];


              tempChicken.add({
                'image':image,
                'title':title,
                'price':price,
                'discription':discription,
                'calories':calories,
                'rating':rating,
                'time':time

              });


            }
            else if(item['CategoryId']=='3')
            {
              var image = item['ImagePath'];
              var title = item['Title'];
              var price = item['Price'];
              var rating = item['Star'];
              var discription = item['Description'];
              var calories = item['Calorie'];
              var time = item['TimeValue'];


              tempSushi.add({
                'image':image,
                'title':title,
                'price':price,
                'discription':discription,
                'calories':calories,
                'rating':rating,
                'time':time

              });


            }
            else{

              if(item['CategoryId']=='4')
              {
                var image = item['ImagePath'];
                var title = item['Title'];
                var price = item['Price'];
                var rating = item['Star'];
                var discription = item['Description'];
                var calories = item['Calorie'];
                var time = item['TimeValue'];


                tempMeat.add({
                  'image':image,
                  'title':title,
                  'price':price,
                  'discription':discription,
                  'calories':calories,
                  'rating':rating,
                  'time':time

                });


              }
              else if(item['CategoryId']=='5')
              {
                var image = item['ImagePath'];
                var title = item['Title'];
                var price = item['Price'];
                var rating = item['Star'];
                var discription = item['Description'];
                var calories = item['Calorie'];
                var time = item['TimeValue'];


                hotDog.add({
                  'image':image,
                  'title':title,
                  'price':price,
                  'discription':discription,
                  'calories':calories,
                  'rating':rating,
                  'time':time

                });


              }

            }
          }





        }
        setState(() {
          burgerList=hotDog;
        });

      }

    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(

        children: [
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [

                Icon(Icons.arrow_back),
                SizedBox(width: 150,),
                Text('Hotdog',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),)

              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
                itemCount: burgerList.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context,index){
                  var image = burgerList[index]['image'];
                  var title = burgerList[index]['title'];
                  var time =  burgerList[index]['time'];
                  var rating   = burgerList[index]['rating'];
                  var price   = burgerList[index]['price'];




                  return Padding(
                    padding: const EdgeInsets.only(top: 5,left: 8,right: 8,bottom: 8),
                    child: SizedBox(
                      height: 160 ,
                      child: Card(

                        child:
                        Row(
                          children: [
                            Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(10),
                                    bottom: Radius.circular(10),),
                                ),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(30),
                                    child: Image.network(image,height: double.infinity,width: 140,fit: BoxFit.cover,))),
                            SizedBox(width: 15,),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start, // align to left
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(width: 15,),
                                  SizedBox(height: 5,),
                                  Text(title,style: TextStyle(fontSize: 16),),
                                  SizedBox(height: 10,),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/images/time_color.png',height: 25,),
                                      SizedBox(width: 5,),
                                      Text('$time min')


                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Image.asset('assets/images/star.png',height: 20,),
                                      SizedBox(width: 5,),
                                      Text('$rating')

                                    ],
                                  ),

                                  SizedBox(height: 5,),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('\$${price}',style: TextStyle(fontSize: 18),),



                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: Container(
                                          width: 80,
                                          child: Card(
                                            color: AppColors.green,
                                            child:Align(child: Text(textAlign: TextAlign.center, '+Add',style: TextStyle(fontSize: 18,color: Colors.white),))
                                            ,
                                          ),
                                        ),
                                      )
                                    ],
                                  )


                                ],
                              ),
                            )


                          ],
                        ),
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),

    );
  }
}