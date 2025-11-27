import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:food/Intro+auth/AuthService.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class PickandUpload {


   static Future<String?> pickAndUplaod() async

  {
    final picker = ImagePicker();

    final image =  await picker.pickImage(source: ImageSource.gallery);

     File imageFile = File(image!.path);

      final bytes =  await imageFile.readAsBytes();
      final base64 = base64Encode(bytes);

      final apiKey = '5af0ce3444c2a27fe5bb3ba5bafac8f5';
    final url = Uri.parse('https://api.imgbb.com/1/upload?key=$apiKey');

     final response =  await http.post(url, body: {'url':base64});
     
     String imageGet = '';
     
     if(response.statusCode==200)
       {
         final data = json.decode(response.body);
         final imageUrl = data['data']['url'];
         imageGet = imageUrl;

       }
     
      await FirebaseFirestore.instance.collection('users').doc(authServices.value.currentUser!.uid).update({
       'image':imageGet
     });

          var firebasePointer =  await FirebaseFirestore.instance.collection('users').doc(authServices.value.currentUser!.uid).get();
      var item =     firebasePointer.data() as Map<String,dynamic>;

      String returnImage = item['image'];

      return returnImage;




     
     
     
     











  }
}