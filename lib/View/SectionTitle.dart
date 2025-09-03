import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget{
  final text;
  const SectionTitle({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyle(
                fontFamily: 'Comic',
                fontSize: 20
            ),
          )
        ],
      );
  }
}