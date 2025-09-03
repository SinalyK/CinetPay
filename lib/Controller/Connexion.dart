import 'package:cinet_pay/Controller/Home.dart';
import 'package:flutter/material.dart';

class Connexion extends StatefulWidget{
  const Connexion({super.key});

  @override
  State<StatefulWidget> createState() {
    return ConnexionState();
  }
}

class ConnexionState extends State<Connexion>{
  late TextEditingController Nomcontroller;
  late TextEditingController Numcontroller;
  final _otpController1= TextEditingController();
  final _otpController2 = TextEditingController();
  final _otpController3 = TextEditingController();
  final _otpController4 = TextEditingController();
  final _focusNode = FocusNode();
  final _formKey = GlobalKey<FormState>();
  bool next=true;


  @override
  void initState() {
    super.initState();
    Nomcontroller=TextEditingController();
    Numcontroller=TextEditingController();
  }

  @override
  void dispose() {
    Nomcontroller.dispose();
    Numcontroller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white,),
      body:Padding(
          padding: EdgeInsets.all(16),
        child: (next)?
        Column(
          children: [
            Text(
              "Entrez votre numéro de téléphone pour commencer",
              style: TextStyle(
                  fontSize: 30,
                fontFamily: "Comic"
              ),
            ),
            const SizedBox(height: 30,),
            Form(
              key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: Numcontroller,
                      style: TextStyle(
                          fontSize: 20
                      ),
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "Nom Complet",
                      ),
                      validator: (value){
                        if(value!.isEmpty){
                          return "Entrez votre Nom";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 30,),
                    TextFormField(
                      controller: Nomcontroller,
                      style: TextStyle(
                          fontSize: 20
                      ),
                      keyboardType: TextInputType.phone,
                      maxLength: 8,
                      decoration: InputDecoration(
                        hintText: "Numéro de Téléphone",
                      ),
                      validator: (value){
                        if(value!.isEmpty){
                          return "Entrez votre numéro";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 30,),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.green)
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          setState(() {
                            next=!next;
                          });
                        }
                      },
                      child: const Text('Suivant',style: TextStyle(color: Colors.white),),
                    ),
                  ],
                )

            )
          ],
        )
         :Column(
              children: [
                Text(
                  "Saisir les 4 chiffres réçu par SMS",
                  style: TextStyle(
                      fontSize: 30,
                      fontFamily: "Comic"
                  ),
                ),
                const SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _otpInputField(_otpController1),
                    _otpInputField(_otpController2),
                    _otpInputField(_otpController3),
                    _otpInputField(_otpController4),
                  ],
                ),
                const SizedBox(height: 30,),
                ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.green)
                  ),
                  onPressed: () {
                    if (_otpController1.text.length == 1 &&
                        _otpController2.text.length == 1 &&
                        _otpController3.text.length == 1 &&
                        _otpController4.text.length == 1) {
                      String OTP="${_otpController1.text}${_otpController2.text}${_otpController3.text}${_otpController4.text}";
                      if(OTP=="1234"){
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context){
                            return Home(isVrai: true);
                          })
                        );
                      }else{
                        showDialog(
                            context: context,
                            builder: (BuildContext ctx) {
                              return AlertDialog(
                                title: const Text("Code Incorrect"),
                                content: const Text("Verifiez et Entrez le bon Code"),
                                actions: [
                                  TextButton(
                                      onPressed: (){
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("OK")
                                  )
                                ],
                              );
                            }
                        );
                      }

                    } else {
                      showDialog(
                          context: context,
                          builder: (BuildContext ctx) {
                            return AlertDialog(
                              title: const Text("Champs Vides"),
                              content: const Text("Entrez tous les 4 Chiffres"),
                              actions: [
                                TextButton(
                                    onPressed: (){
                                      Navigator.of(context).pop();
                                    }, 
                                    child: const Text("OK")
                                )
                              ],
                            );
                          }
                      );
                    }
                  },
                  child: const Text('Suivant',style: TextStyle(color: Colors.white),),
                )
              ]
          )
      )
    );
  }




  Widget _otpInputField(TextEditingController controller) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        focusNode: _focusNode,
        maxLength: 1,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          border: InputBorder.none,
          counterText: '',
        ),
        onChanged: (text) {
          if (text.length == 1) {
            _focusNode.nextFocus();
          }
        },
      ),
    );
  }
}
