import 'package:flutter/material.dart';
import 'package:flutter_application_1/lib/homepage.dart';
import '../../lib/MainPageWidget.dart';
 

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Layout Sample',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MainPageWidget()
    );
  }
}
