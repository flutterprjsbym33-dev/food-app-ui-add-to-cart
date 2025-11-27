import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:food/Intro+auth/AuthService.dart';

class CartProvider with ChangeNotifier
{

  void addToCart(Map<String,dynamic> cartItems)
  {
    String uid = authServices.value.currentUser!.uid;

    FirebaseFirestore.instance.collection('users')
        .doc(uid).collection('cartItems')
        .add(cartItems);

  }
  
     Stream<QuerySnapshot> getAllCartItems()
  {
    print("Fetching cart for user: ${authServices.value.currentUser!.uid}"); // ✅ see logs
     return    FirebaseFirestore.instance.collection('users')
        .doc(authServices.value.currentUser!.uid)
        .collection('cartItems').snapshots();
    
  }
  
  void confirmOrder(List<DocumentSnapshot> docs,List<String> ids) async
  {
    
  var cardPointer =   await FirebaseFirestore.instance.collection('users')
        .doc(authServices.value.currentUser!.uid).collection('cartItems');

  List<Map<String,dynamic>> selectedItems = [];

  for(var id in ids)
    {
      var item = await cardPointer.doc(id).get();
      var sItem = item.data() as Map<String , dynamic>;
      selectedItems.add(sItem);
    }

  var dName =  await FirebaseFirestore.instance.collection('users')
      .doc(authServices.value.currentUser!.uid).get();

  var tempName = dName.data() as Map<String,dynamic>;
  String name = tempName['fullName'];


  FirebaseFirestore.instance.collection('Orders').doc(authServices.value.currentUser!.uid).set({
    'byerName':name,
    'item':selectedItems,
    'time':Timestamp.now(),
    'status':'pending'
  });


  for(var id in ids)
    {
      cardPointer.doc(id).delete();
    }




    
  }


}