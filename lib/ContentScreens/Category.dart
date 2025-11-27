import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/BurgerScreen.dart';
import 'package:food/ContentScreens/ChickenScreen.dart';
import 'package:food/ContentScreens/HotDog.dart';
import 'package:food/ContentScreens/PizzScreen.dart';
import 'package:food/ContentScreens/Sushi.dart';
import 'package:food/ContentScreens/meat.dart';

class Category extends StatefulWidget{
  @override
  State<Category> createState() {
    return  _Category();
  }

}

class  _Category  extends State<Category>{

  List<Map<String,dynamic>> foodCategory = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCategory();
  }


void getCategory()
{
  DatabaseReference dRef = FirebaseDatabase.instance.ref('Category');
  dRef.onValue.listen((event){

    var data = event.snapshot.value;
    print('ItemsList :$data');

    List<Map<String,dynamic>> temp = [];

    if(data!=null && data is List)
      {

        for(var item in data)
        {

          var image = item['ImagePath'];
          var name = item['Name'];

          temp.add({
            'image':image,
            'name':name
          });





        }
      }

    setState(() {
      foodCategory=temp;
    });

  });


}
















  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: foodCategory.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),

      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 10,
        childAspectRatio: 1.05

      ),
      itemBuilder: (BuildContext context, int index) {
        final image = foodCategory[index]['image'];
        final title = foodCategory[index]['name'];

        return GestureDetector(
          onTap: (){
            moveAccordingly(context, index);

          },
          child: Container(
            height: 95,width: 150,
            child: Card(
              child: Column(
                children: [
                  Image.network(image,height: 80,),
                  SizedBox(height: 5,),
                  Text(title)
                ],
              ),
            ),
          ),
        );


      },

    );
  }
}

void moveAccordingly(BuildContext context, int index)
{
  switch(index)
      {
    case 0: Navigator.push(context, MaterialPageRoute(builder: (context)=>PizzaScreen())); break;
    case 1: Navigator.push(context, MaterialPageRoute(builder: (context)=>Burgerscreen())); break;
    case 2: Navigator.push(context, MaterialPageRoute(builder: (context)=>Chickenscreen())); break;
    case 3: Navigator.push(context, MaterialPageRoute(builder: (context)=>Sushi())); break;
    case 4: Navigator.push(context, MaterialPageRoute(builder: (context)=>Meat())); break;
    case 5: Navigator.push(context, MaterialPageRoute(builder: (context)=>HotDog())); break;

  }
}