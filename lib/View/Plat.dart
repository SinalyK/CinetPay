import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Plat extends StatelessWidget{
  final String url;
  final String name;
  final int price;
  final double height;
  final double width;
  final VoidCallback? callback;
   Plat({super.key, required this.url, required this.name, required this.price, required this.height, required this.width, this.callback});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color:Color.fromRGBO(240, 240, 240, 1),
            //image: DecorationImage(image: AssetImage(url),fit: BoxFit.fill)
          ),
      child: Column(
        children: [
        Card(
          child: Image(image: AssetImage(url),
            fit: BoxFit.fill,width: 150,
            height: 80,
          ),
        ),
          Text(
              name,
            style: TextStyle(
                fontSize: 20
            ),
          ),
          Text(
            "$price FCFA",
            style: TextStyle(
                fontFamily: 'Comic',
                fontSize: 20
            ),
          ),
          ElevatedButton(
              onPressed: callback,
              child: Icon(Icons.add,color: Colors.red,)
          )
        ],
      ),
    );
  }
  Future addToPanier() async {

  }

}