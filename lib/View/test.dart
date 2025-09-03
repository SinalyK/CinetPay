import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListTile dans une Column'),
      ),
      body: Column(
        children: [
          const Text(
            "COMMANDE",
            style: TextStyle(
                fontFamily: "School",
                fontSize: 30
            ),
          ),
          SizedBox(height: 30,),
          const Divider(),
        ListTile(
          leading: Image.asset("images/egg-bacon-burger.jpg",width: 100,height: 100,fit: BoxFit.cover,),
          title: Text("hgwlXISGUI"),
          subtitle: Text("uqwhdi. \n 7800"),
          trailing: Icon(Icons.delete)
        ),
          ListTile(
            title: Text('Item 1'),
            subtitle: Text('Sous-titre de l\'item 1'),
            leading: Icon(Icons.arrow_forward),
            trailing: Icon(Icons.delete),
          ),
          ListTile(
            title: Text('Item 2'),
            subtitle: Text('Sous-titre de l\'item 2'),
            leading: Icon(Icons.arrow_forward),
            trailing: Icon(Icons.delete),
          ),
          Text('Autre élément de la colonne'),
          ElevatedButton(
            onPressed: () {},
            child: Text('Bouton'),
          ),
        ],
      ),
    );
  }
}
