import 'package:cinet_pay/View/DetailsLivraison.dart';
import 'package:cinet_pay/View/PaymentMethod.dart';
import 'package:cinet_pay/View/PlatPanier.dart';
import 'package:flutter/material.dart';

import '../View/Plat.dart';

class Panier extends StatefulWidget{
  //final List<PlatPanier> plats;
  const Panier({super.key});

  @override
  State<StatefulWidget> createState() {
    return PanierState();
  }
}

class PanierState extends State<Panier>{
  late TextEditingController adresse;
  late TextEditingController gift;
  late TextEditingController numero;

  @override
  void initState() {
    super.initState();
    adresse=TextEditingController();
    gift=TextEditingController();
    numero=TextEditingController();
  }

  @override
  void dispose() {
    adresse.dispose();
    gift.dispose();
    numero.dispose();
    super.dispose();
  }

  final List<PlatPanier> plats=[
    PlatPanier(url: "images/cheese.jpg", name: "Cheese", price: 2500, desc: 'Lorem ipsum dolor, sit amet',),
    PlatPanier(url: "images/egg-bacon-burger.jpg", name: "Burger", price: 1500, desc: 'Lorem ipsum dolor, sit amet',)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PANIER"),
        centerTitle: true,
        backgroundColor: Color.fromRGBO(20,176,45,0.9),
        actions: [
          Padding(
              padding: EdgeInsets.all(15),
            child: InkWell(
              child: Icon(Icons.delete),
            ),
          )
        ],
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              const Text(
                "COMMANDE",
                style: TextStyle(
                    fontFamily: "School",
                    fontSize: 30
                ),
              ),
              SizedBox(height: 5,),
              const Divider(),
              PlatPanier(url: "images/egg-bacon-burger.jpg", name: "Burger", price: 1500, desc: 'Lorem ipsum dolor, sit amet',),
              PlatPanier(url: "images/egg-bacon-burger.jpg", name: "Burger", price: 1500, desc: 'Lorem ipsum dolor, sit amet',),
              //PlatPanier(url: "images/egg-bacon-burger.jpg", name: "Burger", price: 1500, desc: 'Lorem ipsum dolor, sit amet',),
              //PlatPanier(url: "images/egg-bacon-burger.jpg", name: "Burger", price: 1500, desc: 'Lorem ipsum dolor, sit amet',),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total ",style: TextStyle(fontSize: 25),),
                  Text("0 FCFA",style: TextStyle(color: Colors.red,fontSize: 18),)
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Frais de Livraison ",style: TextStyle(fontSize: 25)),
                  Text("2000 FCFA",style: TextStyle(color: Colors.red,fontSize: 18),)
                ],
              ),
              const Divider(),
              const Text(
                "Détails de livraison",
                style: TextStyle(
                    fontFamily: "School",
                    fontSize: 30
                ),
              ),
              DetailLivraison(adresse: adresse, gift: gift, numero: numero),
              const SizedBox(height: 15,),
              const Divider(),
              const Text(
                "Moyen de paiement",
                style: TextStyle(
                    fontFamily: "School",
                    fontSize: 30
                ),
              ),
              PaymentMethod()
            ],
          ),
        ),
      )
      );
  }
}