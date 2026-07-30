import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled2/Routes/App_Route.dart';
void main() {
  runApp( MyApp());
}


class MyApp extends StatelessWidget {
   MyApp({super.key});
  final GoRouter router = AppRouter().appRoute;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "The Winner",
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData.dark(),
    );
  }
}