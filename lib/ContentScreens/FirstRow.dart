import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:food/ContentScreens/PickAndUploadImage.dart';

class FirstRow extends StatefulWidget {
  @override
  State<FirstRow> createState() {

   return _FirstRow();
  }

}

class _FirstRow  extends State<FirstRow>{

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  String url = '';
  @override
  Widget build(BuildContext context) {
    return

     SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              SizedBox(height: 50,
              child: GestureDetector(
                onTap: (){openDrawer();},
                  child: Icon(Icons.list,size: 30,))),
               SizedBox(width: 15,),
              Container(
                alignment: Alignment.center,
                height: 45,width: 270,
                child: TextField(

                  decoration: InputDecoration(

                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search',
                        border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )
                  ),
                ),
              ),

              Image.asset('assets/images/bell_icon.png',height: 55,)

            ],

          ),
        ),
      );
  }
}