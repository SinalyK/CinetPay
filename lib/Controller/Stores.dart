import 'package:flutter/material.dart';

class Stores extends StatefulWidget{
  const Stores({super.key});

  @override
  State<StatefulWidget> createState() {
    return StoreState();
  }

}

class StoreState extends State<Stores>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Boutiques"),
      ),
      body: Container(
        color: Colors.green,
      )
    );
  }

}