import 'package:cinet_pay/Controller/Panier.dart';
import 'package:cinet_pay/Controller/Stores.dart';
import 'package:cinet_pay/Controller/Profil.dart';
import 'package:cinet_pay/Paiement.dart';
import 'package:cinet_pay/View/PlatPanier.dart';
import 'package:cinet_pay/View/PopularItem.dart';
import 'package:cinet_pay/View/PubCard.dart';
import 'package:cinet_pay/View/Resto.dart';
import 'package:cinet_pay/View/RestoCard.dart';
import 'package:cinet_pay/View/SectionTitle.dart';
import 'package:badges/badges.dart' as badges;
import 'package:cinet_pay/View/test.dart';
import 'package:flutter/material.dart';

import 'Restaurants.dart';

class Home extends StatefulWidget{
  final bool isVrai;
  const Home({super.key, required this.isVrai});

  @override
  State<StatefulWidget> createState() {
    return HomeState();
  }
}

class HomeState extends State<Home>{
  String name="Sinaly";
  List<String> images=["images/achoura.jpg","images/baaramusso.jpg","images/lipton.jpg","images/maggi.jpg"];
  List <String> popular=["images/arbab.jpg","images/Buger.png","images/KFC.jpg","images/cream.png"];
  List <String> boutiques=["images/azar.png","images/cim.png","images/fitini.png","images/myra.jpg","images/nakara.jpg","images/shell.png","images/shopreate.jpg","images/tonino.jpg","images/Total.png"];
   final ScrollController controller=ScrollController();

  void startAutoScroll() {
    Future.delayed(Duration(seconds: 1), () {
      if (controller.hasClients) {
        controller.animateTo(
          controller.position.maxScrollExtent,
          duration: Duration(seconds: 20),
          curve: Curves.linear,
        ).then((_) {
          // Revenir au début après avoir atteint la fin
          controller.jumpTo(0);
          startAutoScroll(); // Relancer l'animation
        });
      }
    });
  }
  @override
  void initState() {
    super.initState();
    startAutoScroll();
  }

  @override
  Widget build(BuildContext context) {
    if(widget.isVrai){
        return Scaffold(
            backgroundColor: Color.fromRGBO(239, 233, 213, 0.9),
              appBar: AppBar(
                elevation: 20,
                automaticallyImplyLeading: false,
                backgroundColor: Color.fromRGBO(20,176,45,0.9),
                title: InkWell(
                  onTap: (){
                    setState(() {
                      name="Kanadjigui";
                    });
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bienvenue,Sinaly',
                        style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.white),
                      ),
                      Text(
                        '290 Bd Sidi Slimane,Berkane',
                        style: TextStyle(fontSize: 14, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                actions: [
                  Padding(
                      padding: EdgeInsets.all(5),
                    child: InkWell(
                      onTap: (){
                        MaterialPageRoute route =MaterialPageRoute(
                            builder: (context){
                              return Profil(nom: "Sinaly",numero: "+212694721500");
                            }
                        );
                        Navigator.of(context).push(route);
                      },
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: Text(
                          'S',
                          style: TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                    )
                  )
                ],
              ),
          body:SingleChildScrollView(
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                    controller: controller,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: images.map((item){
                        return PubCard(url: item,);
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 10,),
                  Padding(
                      padding: EdgeInsets.all(10),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Rechercher...",
                        hintStyle: Theme.of(context).textTheme.titleLarge,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        )
                      ),
                  ),
                  ),
                  const SizedBox(height: 10,),
                  Text("De quoi avez vous Besoin aujourd'hui ?",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight:FontWeight.bold,
                        fontFamily: 'Boldern'
                    ),
                  ),
                  const SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Resto(nom: "Restaurants",url: "images/Humberger.jpg", Page: Restaurants(),),
                      Resto(nom: "Supermarchés et Boutiques",url: "images/course.jpg",Page: Stores(),)
                    ],
                  ),
                  SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Divider(),
                          SectionTitle(text: "POPULAIRES",),
                          const SizedBox(height: 10,),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child:
                            Row(
                              children: [
                                Popularitem(nom: "ARBAB CHICKEN",url: popular[0],isResto: true,),
                                Popularitem(nom: "BURGER&CO",url: popular[1], isResto: true,),
                                Popularitem(nom: "KARAM FC",url: popular[2], isResto: true,),
                                Popularitem(nom: "N'ICE CREAM",url: popular[3], isResto: true,)
                              ],
                            ),
                          ),
                          const SizedBox(height: 20,),
                          const Divider(),
                          SectionTitle(text: "LES MIEUX NOTES ⭐",),
                          const SizedBox(height: 10,),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child:
                            Row(
                              children: [
                                RestoCard(nom: "Quick Burger",url: "images/egg-bacon-burger.jpg",big: false,),
                                RestoCard(nom: "Le Roi Du Poulet",url: "images/poutine.jpg",big: false,),
                                RestoCard(nom: "Dabali Xpress",url: "images/strawberry-soda.jpg",big: false,),
                                RestoCard(nom: "Sanata",url: "images/oreo-ice.jpg",big: false,)
                              ],
                            ),
                          ),
                          const SizedBox(height: 20,),
                          const Divider(),
                          SectionTitle(text: "SUPERMARCHES ET BOUTIQUES",),
                          const SizedBox(height: 10,),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child:
                            Row(
                              children: [
                                Popularitem(nom: "AZAR LIBRE ",url: boutiques[0], isResto: false,),
                                Popularitem(nom: "CIM-MARKET",url: boutiques[1], isResto: false,),
                                Popularitem(nom: "FITNI-MARKET",url: boutiques[2], isResto: false,),
                                Popularitem(nom: "MYRA-MARKET",url: boutiques[3], isResto: false,),
                                Popularitem(nom: "NAKARA",url: boutiques[4], isResto: false,),
                                Popularitem(nom: "SHELL",url: boutiques[5], isResto:false,),
                                Popularitem(nom: "SHOPREATE",url: boutiques[6], isResto: false,),
                                Popularitem(nom: "TONINO",url: boutiques[7], isResto: false,),
                                Popularitem(nom: "TOTAL",url: boutiques[8], isResto: false,),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20,),
                          const Divider(),
                          SectionTitle(text: "RESTAURANTS",),
                          const SizedBox(height: 10,),
                          RestoCard(nom: "Quick Burger",url: "images/egg-bacon-burger.jpg",big: true,),
                          RestoCard(nom: "Le Roi Du Poulet",url: "images/poutine.jpg",big: true,),
                          RestoCard(nom: "Sanata",url: "images/Attieke.jpg",big: true,),
                          RestoCard(nom: "Degue Xpress",url: "images/Degue.jpg",big: true,),
                          RestoCard(nom: "Fakoye Douman",url: "images/Fakoye.jpg",big: true,),
                          RestoCard(nom: "Dabali Xpress",url: "images/placali.jpg",big: true,),
                          RestoCard(nom: "Senegal Rek",url: "images/tchep.jpg",big: true,),

                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
              backgroundColor: Color.fromRGBO(20,176,45,0.9),
            child: badges.Badge(
              badgeContent: Text('3'),
              badgeStyle: badges.BadgeStyle(
                badgeColor: Colors.white
              ),
              child: Icon(Icons.shopping_cart,size: 35,),
            ),
              onPressed: (){
                MaterialPageRoute route=MaterialPageRoute(builder: (context){
                  return Panier();
                });
                Navigator.of(context).push(route);
              }
          ),
        );
    }else{
      return Container(
        width: 50,
        height: 50,
        child: CircularProgressIndicator(color: Colors.white38,),
      );
    }
  }
}