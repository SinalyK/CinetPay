import 'package:cinet_pay/Controller/Home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../Paiement.dart'; // L'écran principal de ton app

class AnimatedSplashScreen extends StatefulWidget {
  @override
  _AnimatedSplashScreenState createState() => _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState extends State<AnimatedSplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => Home(isVrai: true)));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(239, 233, 213, 0.9),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo animé avec effet de zoom + rotation
            Image.asset("images/logoIKAPLAT.jpg", width: 300)
                .animate()
                .fade(duration: 1.seconds)
                .scale(duration: 1.seconds,)
                .then()
                .rotate(duration: 1.seconds),

            /*SizedBox(height: 40),

            // Texte animé avec effet d'apparition et défilement
            Text("Bienvenue !",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))
                .animate()
                .fade(duration: 2.seconds)
                .slideY(begin: 1, end: 0),*/
          ],
        ),
      ),
    );
  }
}
