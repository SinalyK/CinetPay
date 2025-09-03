import 'package:cinet_pay/View/addButton.dart';
import 'package:flutter/material.dart';

class PlatPanier extends StatefulWidget {
  final String url;
  final String name;
  final String desc;
  final int price;

  const PlatPanier({super.key, required this.url, required this.name, required this.desc, required this.price});
  @override
  State<StatefulWidget> createState() {
    return PlatPanierState();
  }
}
  class PlatPanierState extends State<PlatPanier>{
  @override
  Widget build(BuildContext context) {
     int quantity=1;
    return ListTile(
      contentPadding: EdgeInsets.all(2),
      leading: Image.asset(widget.url,width: 100,height: 100,fit: BoxFit.cover,),
      title: Text(widget.name),
      subtitle: Column(
        children: [
          Text(widget.desc),
          AddButton(),
        ],
      ),
      trailing: Text("${widget.price} FCFA",style: TextStyle(fontFamily: "Kachika",fontSize: 20),),
    );
  }
}