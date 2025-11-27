import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/Provider/Provider.dart';
import 'package:food/Intro+auth/introScree.dart';
import 'package:provider/provider.dart';


import 'ContentScreens/Home.dart';
import 'firebase_options.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(
    create: (_)=> CartProvider(),

      child
      : const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:IntroScreen(),
    );
  }
}


