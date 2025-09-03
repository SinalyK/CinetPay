import 'package:flutter/material.dart';

class PaymentMethod extends StatefulWidget{
  const PaymentMethod({super.key});

  @override
  State<StatefulWidget> createState() {
    return PaymentState();
  }
}

class PaymentState extends State<PaymentMethod>{
  bool isclick=true;
  bool _isclick=false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: (){
                  setState(() {
                    _isclick=isclick;
                    isclick=!isclick;
                  });
              },
              child: Container(
                width: MediaQuery.of(context).size.width*0.4,
                height: MediaQuery.of(context).size.width*0.15,
                decoration: BoxDecoration(
                    color: (isclick)?Colors.green:Colors.grey,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Column(
                  children: [
                    Text("Mobile Money",
                      style: TextStyle(
                        color:(isclick)?Colors.white:Colors.black,
                        fontSize: 20
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("images/OM.png",width: 30,height: 30,fit: BoxFit.cover,),
                        Image.asset("images/Mobicash.png",width: 30,height: 30,fit: BoxFit.cover,),
                      ],
                    )
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: (){
                  setState(() {
                    isclick=_isclick;
                    _isclick=!_isclick;
                  });
              },
              child: Container(
                width: MediaQuery.of(context).size.width*0.4,
                height: MediaQuery.of(context).size.width*0.15,
                decoration: BoxDecoration(
                  color: (_isclick)?Colors.green:Colors.grey,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: Column(
                  children: [
                    Text("Carte Bancaire",
                      style: TextStyle(
                          color:(_isclick)?Colors.white:Colors.black,
                        fontSize: 20
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("images/visa.png",width: 30,height: 30,fit: BoxFit.cover,),
                        Image.asset("images/masterCard.jpeg",width: 30,height: 30,fit: BoxFit.cover,),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
        SizedBox(height: 30,),
        (isclick)
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
                "Numéro de Téléphone",
              style: TextStyle(
                fontSize: 20
              ),
            ),
            TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "7898XXXX"
              ),
            ),
          ],
        ):Column(),
        (_isclick)?
            Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Nom sur la Carte",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 5,),
            TextField(
              decoration: InputDecoration(
                  hintText: "Numéro de la Carte",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)
                  )
              ),
            ),
            SizedBox(height: 5,),
            TextField(
              decoration: InputDecoration(
                  hintText: "Date d'expiration",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)
                  )
              ),
            ),
            SizedBox(height: 5,),
            TextField(
              decoration: InputDecoration(
                  hintText: "CVV",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)
                  )
              ),
            ),
          ],
        )
        :Column(),
          SizedBox(height: 20,),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor:MaterialStateProperty.all(Colors.green)
            ),
              onPressed: (){
                
              }, 
              child: Text("FINALISER LA COMMANDE",style: TextStyle(color: Colors.white),)
          )  
      ],
    );
  }
}