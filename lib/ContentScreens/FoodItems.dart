import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/detailsScreen.dart';

class FoodItems extends StatefulWidget{
  @override
  State<FoodItems> createState() {
    return _FoodItems();
  }

}

class _FoodItems extends State<FoodItems>{

  List<Map<String,dynamic>> foodList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadFoodItems();
  }







  void loadFoodItems()
  {
    DatabaseReference dref = FirebaseDatabase.instance.ref('Foods');
    dref.onValue.listen((event){

      var data = event.snapshot.value;


      if(data is List)
        {

           List<Map<String,dynamic>> tempList =[];


          for(var item in data)
            {
              var image = item['ImagePath'];
              var title = item['Title'];
              var price = item['Price'];
              var rating = item['Star'];
              var discription = item['Description'];
              var calories = item['Calorie'];
              var time = item['TimeValue'];


              tempList.add({
                'image':image,
                'title':title,
                'price':price,
                'discription':discription,
                'calories':calories,
                'rating':rating,
                'time':time

              });



            }
          setState(() {
            foodList=tempList;
          });



        }

    });
  }







  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: foodList.length,
         shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
         // ✅
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 5,
            crossAxisSpacing: 15,
          childAspectRatio: 0.75
        ),
        itemBuilder: (context,index) {
          var image = foodList[index]['image'];
          var title = foodList[index]['title'];
          var rating = foodList[index]['rating'];
          var price = foodList[index]['price'];
          var time = foodList[index]['time'];
          var calories = foodList[index]['calories'];
          var discription = foodList[index]['discription'];


          return  GestureDetector(
              onTap: (){

               Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsScreen(image: image,
                   title: title, rating: rating,
                   price: price, time: time, calories: calories, discription: discription,)));

              },
              child: Container( // ❌ removed Flexible
                child: Column(
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.network(image,height: 115,)
                    ),
                    SizedBox(height: 5,),
                    SizedBox(
                      height: 120,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Align(alignment: Alignment.center, child:  Text(title,style: TextStyle(fontSize: 16,),maxLines: 1,)),
                             SizedBox(height: 10,),
                              Row(
                                children: [
                                  Image.asset('assets/images/star.png',height: 20),
                                  Text('$rating')
                                ],
                              ),
                              SizedBox(height: 10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [

                                      Text('\$$price',style: TextStyle(fontSize: 20),)
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(Icons.watch_later),
                                      Text('$time')
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );

        }
    );
  }

}