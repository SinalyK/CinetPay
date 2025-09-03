import 'dart:async';
import 'dart:math';

import 'package:cinetpay/cinetpay.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Paiement extends StatefulWidget {
  const Paiement({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<Paiement> {
  TextEditingController amountController = TextEditingController();
  Map<String, dynamic>? response;
  Color? color;
  IconData? icon;
  String? message;
  bool show = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const String title = 'CinetPay Demo';
    return CinetPayCheckout(
        title: 'Guichet de paiement',
        configData: <String, dynamic> {
          'apikey': '10254835616794fefceec7b2.81882540',
          'site_id': '105886391',
          'notify_url': 'https://mondomaine.com/notify/'
        },
        paymentData: <String, dynamic> {
          'transaction_id': 'YOUR_TRANSACTION_ID',
          'amount': 100,
          'currency': 'XOF',
          'channels': 'ALL',
          'description': 'Test de paiement'
        },
        waitResponse: (response) {
          print(response);
        },
        onError: (error) {
          print(error);
        }
    );
  }
}