import 'package:flutter/material.dart';
import 'package:gamestore/pages/home/home.dart';

void main(){
  runApp(MyAPP());
}

class MyAPP extends StatelessWidget {
  const MyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game store',
      debugShowCheckedModeBanner: false,
      home: HomePage()
    );
  }
}