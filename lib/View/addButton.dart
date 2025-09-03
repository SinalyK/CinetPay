import 'package:flutter/material.dart';

class AddButton extends StatefulWidget {
  const AddButton({super.key});

  @override
  _QuantiteWidgetState createState() => _QuantiteWidgetState();
}

class _QuantiteWidgetState extends State<AddButton> {
  int _quantite = 1;

  void _incrementQuantite() {
    setState(() {
      _quantite++;
    });
  }

  void _decrementQuantite() {
    setState(() {
      if (_quantite > 1) {
        _quantite--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
        children: [
    IconButton(
    icon: Icon(Icons.remove),
    onPressed: _decrementQuantite,
    ),
          Text(_quantite.toString()),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _incrementQuantite,
          ),
        ],
    );
  }
}
