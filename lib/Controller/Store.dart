import 'package:flutter/material.dart';

class Store extends StatefulWidget{
  final String name;
  final String url;
  const Store({super.key, required this.name, required this.url});

  @override
  State<StatefulWidget> createState() {
    return StoreState();
  }
}

class StoreState extends State<Store>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
      ),
      body: Center(
          child: Column(
            children: [
              Image.asset(
                  widget.url,
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.width/2,
                fit: BoxFit.cover,
              ),
            ],
          ),
      ),
    );
  }
}