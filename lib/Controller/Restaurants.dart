import 'package:flutter/material.dart';

class Restaurants extends StatefulWidget{
  const Restaurants({super.key});

  @override
  State<StatefulWidget> createState() {
    return RestaurantState();
  }

}

class RestaurantState extends State<Restaurants>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurants"),
      ),
      body: Container(
        color: Colors.red,
      ),
    );
  }
}