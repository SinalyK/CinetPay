import 'package:cinet_pay/Controller/Resto.dart';
import 'package:cinet_pay/Controller/Store.dart';
import 'package:flutter/material.dart';

class Popularitem extends StatelessWidget{
  final nom;
  final url;
  final bool isResto;
  const Popularitem({super.key, this.nom, this.url, required this.isResto});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        MaterialPageRoute route=MaterialPageRoute(builder: (context){
          return (isResto)? Resto(name: nom, url: url,):Store(name: nom, url: url,);
        });
        Navigator.of(context).push(route);
      },
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width/2.5,
            height: MediaQuery.of(context).size.width/5,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                //image: DecorationImage(image: AssetImage(url),fit: BoxFit.fill,)
            ),
            child: Card(
              clipBehavior: Clip.antiAlias,
              //elevation: 20,
              child: Image.asset(url,fit: BoxFit.fill,),
            ),
          ),
          Text("$nom",
            style: TextStyle(
                fontFamily: 'January',
                fontSize: 20
            ),
          )
        ],
      ),
    );
  }
}