import 'package:cinet_pay/View/Plat.dart';
import 'package:flutter/material.dart';

class Menu extends StatelessWidget{
  final String name;
  final List<Plat> plats;
  final double height;
  final double width;
  final VoidCallback? callback;

  const Menu({super.key, required this.name, required this.plats, required this.height, required this.width, this.callback});
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1,
        ),
        itemCount: plats.length,
        itemBuilder: (context,index){
          return Plat(url: plats[index].url, name: plats[index].name, price: plats[index].price, height: height, width: width, callback:callback,);
        }
    );
  }
}