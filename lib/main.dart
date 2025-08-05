import 'package:flutter/material.dart';
import 'chat_screen.dart';
void main() {
  runApp(const MyApp());
}
class player {
  String name;
  int score;
   player({required this.name , this.score=0});
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "The Winner",
      debugShowCheckedModeBanner: false,
      home:  PlayerCountPage(),
    );
  }
}