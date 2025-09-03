import 'package:flutter/material.dart';

class Resto extends StatelessWidget{
  final nom;
  final url;
  final StatefulWidget Page;
   Resto({super.key, this.nom, this.url, required this.Page});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        MaterialPageRoute route=MaterialPageRoute(builder: (context){
          return Page;
        });
        Navigator.of(context).push(route);
      },
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width*0.4,
            height: MediaQuery.of(context).size.width/2.5,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                //image: DecorationImage(image: AssetImage(url),fit: BoxFit.fill)
            ),
            child: Card(
              elevation: 10,
              child: Image(image: AssetImage(url),fit: BoxFit.cover,),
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