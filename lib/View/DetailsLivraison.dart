import 'package:flutter/material.dart';

class DetailLivraison extends StatelessWidget{
  final TextEditingController adresse;
  final TextEditingController gift;
  final TextEditingController numero;
  const DetailLivraison({super.key, required this.adresse, required this.gift, required this.numero});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          TextField(
            controller: adresse,
            decoration: InputDecoration(
              icon: Icon(Icons.house_rounded),
              hintText: "Adresse de Livraison"
            ),
          ),
          TextField(
            controller: adresse,
            decoration: InputDecoration(
                icon: Icon(Icons.card_giftcard),
                hintText: "Vous envoyez a quelqu'un d'autre ?"
            ),
          ),
          TextField(
            controller: adresse,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
                icon: Icon(Icons.phone_android_outlined),
                hintText: "Numero de Telephone"
            ),
          )
        ],
      ),
    );
  }
}