import 'package:cinet_pay/Controller/Resto.dart';
import 'package:cinet_pay/Controller/Store.dart';
import 'package:flutter/material.dart';

class RestoCard extends StatelessWidget{
  final nom;
  final url;
  final bool big;

  const RestoCard({super.key, this.nom, this.url, required this.big});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        MaterialPageRoute route=MaterialPageRoute(builder: (context){
          return Resto(name: nom, url: url,);
        });
        Navigator.of(context).push(route);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.all(5),
            width: (big)?MediaQuery.of(context).size.width*0.9:MediaQuery.of(context).size.width*0.8,
            height: (big)? MediaQuery.of(context).size.width/2.5:MediaQuery.of(context).size.width/3.5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(image: AssetImage(url),fit: BoxFit.fill,)
            ),
            //child: Icon(Icons.save_alt_outlined),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("$nom",
                style: TextStyle(
                    fontFamily: 'January',
                    fontSize: 20
                ),
              ),
              SizedBox(width:(big)?MediaQuery.of(context).size.width/2.5:MediaQuery.of(context).size.width/3,),
              Icon(Icons.star),
              Text("4.5 ",
                style: TextStyle(
                    fontFamily: 'January',
                    fontSize: 20
                ),
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.motorcycle),
              Text("25-35 min"),
              SizedBox(width:MediaQuery.of(context).size.width/2,),
            ],
          )
        ],
      ),
    );
  }
}