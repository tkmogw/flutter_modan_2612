import 'package:flutter/material.dart';
import 'secondpage.dart';

class FirstPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title : Text("ページ(1)")
      ),
      body : Center(
        child: TextButton(
          child: Text("最初のページに戻る"),
          // （1） 前の画面に戻る
          onPressed: (){
           Navigator.pushReplacement(
            context,
          MaterialPageRoute(
             builder: (context) => SecondPage(),
       ));
      }         
        ),
      )
    );
  }
}