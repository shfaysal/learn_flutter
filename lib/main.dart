import 'package:e_shop/routes/app_routes.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp.router(
      title: "Flutter Bottom Nav",
      routerConfig: router,
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}
