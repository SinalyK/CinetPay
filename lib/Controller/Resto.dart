import 'dart:convert';

import 'package:cinet_pay/View/Menu.dart';
import 'package:cinet_pay/View/Plat.dart';
import 'package:cinet_pay/View/SectionTitle.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Resto extends StatefulWidget{
  final String name;
  final String url;
  const Resto({super.key, required this.name, required this.url});

  @override
  State<StatefulWidget> createState() {
    return RestoState();
  }
}

class RestoState extends State<Resto>{
  @override
  Widget build(BuildContext context) {
    List <Plat> plats=[
      Plat(url: "images/cheese.jpg", name: "Cheese", price: 2500,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/egg-bacon-burger.jpg", name: "Burger", price: 1500,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/potatoes.jpg", name: "Potatoes", price: 1000,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/poutine.jpg", name: "Poutine", price: 5000,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/sparkling.jpg", name: "Sparkling", price: 3000,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/strawberry-soda.jpg", name: "Soda", price: 2500,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/cupcake.jpg", name: "CupCake", price: 3500,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
      Plat(url: "images/Degue.jpg", name: "Degue", price: 1000,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,)
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        backgroundColor: Color.fromRGBO(20,176,45,0.9),
      ),
      body: SingleChildScrollView(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.width/2,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(widget.url),fit: BoxFit.cover),
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(10),bottomLeft: Radius.circular(10))
              ),
              child: Padding(
                  padding: EdgeInsets.only(left: 5,right: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(widget.name.toUpperCase(),
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Comic',
                          fontSize: 20),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: EdgeInsets.all(10),
                          width: 100,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color:Color.fromRGBO(240, 240, 240, 0.7),
                          ),
                          child: Text("25-35 \n min",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18
                            ),
                          ),
                        ),
                        Container(
                          width: 100,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color:Color.fromRGBO(240, 240, 240, 0.7),),
                          child: Text("⭐ 4.2 \n 200+",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ),
            const Divider(),
             Padding(
                padding: EdgeInsets.all(10),
                child:Column(
                  children: [
                    SectionTitle(text: "description".toUpperCase(),),
                    Text("Lorem ipsum dolor, sit amet consectetur adipisicing elit. Assumenda voluptas necessitatibus cumque, molestiae quae mollitia quod veniam, sunt quo commodi fugit nihil suscipit quisquam veritatis cupiditate blanditiis odio minima. Voluptatem.Odio ullam ipsum saepe quas! Ipsa debitis inventore sit aut, fuga laboriosam corporis eveniet accusamus blanditiis est porro quos unde, labore adipisci excepturi ut. Cupiditate ut commodi veritatis dolorem."),
                    const Divider(),
                    SectionTitle(text: "PLATS",),
                    Menu(name: "PLATS", plats: plats,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
                    const Divider(),
                    SectionTitle(text: "BOISSONS",),
                    Menu(name: "PLATS", plats: plats,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
                    const Divider(),
                    SectionTitle(text: "DESSERTS",),
                    Menu(name: "PLATS", plats: plats,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8),
                    SizedBox(height: 100,),

                    //Plat(url: plats[1].url, name: plats[1].name, price: plats[1].price,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
                    //Plat(url: plats[1].url, name: plats[1].name, price: plats[1].price,width: MediaQuery.of(context).size.width*0.4, height: MediaQuery.of(context).size.width/1.8,),
                    //Menu(name: "NOUVEAUTES", plats: plats),
                  ],
                ),
             ),
          ],
        ),
      )
    );
  }

}