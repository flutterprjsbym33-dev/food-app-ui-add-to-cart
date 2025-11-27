import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/PickAndUploadImage.dart';
import 'package:food/Intro+auth/AuthService.dart';

class MyProfile extends StatefulWidget {
  @override
  State<MyProfile> createState() {
    return _MyProfile();
  }

}

class _MyProfile extends State<MyProfile>{


  String url ='';
  var getName ='';
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     fetchName();
  }
  
  
   void fetchName() async{
     var cardPointer = await  FirebaseFirestore.instance
         .collection('users')
         .doc(authServices.value.currentUser!.uid).get();
     
     var item = cardPointer.data() as Map<String,dynamic>;
     var name = item['fullName'];
     
     setState(() {
       getName = name;
     });
     
     
    
  }

  void getOrderItems()
  {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            GestureDetector(
                              onTap: () async {

                                String? url1 =  await PickandUpload.pickAndUplaod();
                                setState(() {
                                  url=url1!;

                                });
                              }              ,
                              child: Card(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)
                                ),
                                child: ClipRRect(
                                  child: Image.asset('assets/images/profile.png',height: 80,),
                                ),
                              ),
                            ),
                            CircleAvatar(
                              radius: 15,


                              child: GestureDetector(

                                  child: Icon(Icons.add,size: 20,)),

                            )

                          ],

                        ),
                        SizedBox(width: 15,),
                        Column(
                          children: [
                            Text(getName,style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),)
                            
                          ],
                        )
                        
                      ],
                    )),
                    GestureDetector(
                      onTap: (){
                        authServices.value.signOut();
                      },
                        child: Icon(Icons.settings,size: 25,color: Colors.black,))
                  ],
                ),
                SizedBox(height: 20,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('My Orders',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w400),),
                    Text('View all Orders >',style: TextStyle(fontSize: 16),)
                  ],
                ),
                SizedBox(height: 8,),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.wallet,size: 20,),
                            SizedBox(height: 5,),
                            Text('To Pay',style: TextStyle(fontSize: 14),)
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.local_shipping,size: 20,),
                            SizedBox(height: 5,),
                            Text('To Ship',style: TextStyle(fontSize: 14),)
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.fire_truck_outlined,size: 20,),
                            SizedBox(height: 5,),
                            Text('To Recive',style: TextStyle(fontSize: 14),)
                          ],
                        ),

                        orderDetails(Icons.message, 'To Review'),
                        orderDetails(Icons.assignment_return, 'Returns &\n Cancellations')

                      ],
                    ),
                  ),
                ),

              ],
            ),
          )),
    );




  }
}

Widget orderDetails(IconData icon, String hint)
{
  return  Column(
    children: [
      Icon(icon,size: 20,),
      SizedBox(height: 5,),
      Text(textAlign: TextAlign.center,hint,style: TextStyle(fontSize: 14),)
    ],
  );
}