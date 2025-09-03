import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Profil extends StatelessWidget{
  final nom;
  final numero;
  const Profil({super.key, this.nom, this.numero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(nom),
            Text(numero)
          ],
        ),
      ),
    );
  }
}