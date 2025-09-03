import 'package:flutter/material.dart';

class PubCard extends StatelessWidget{
  final url;
  const PubCard({super.key, this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width*0.8,
      height: MediaQuery.of(context).size.width/3.5,
      margin: EdgeInsets.all(10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20)
      ),
      child: Image.asset(url,fit: BoxFit.fill,),
    );
  }
}