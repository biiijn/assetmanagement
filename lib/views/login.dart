import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Login", style:
      //     TextStyle(
      //       fontWeight : FontWeight.bold,
      //     ),),
      // ),
      appBar: AppBar(),
         body : Column(
           children: [
             Image.asset("name"),
             Text("Welcome Back", style:
                 TextStyle(
                   fontWeight : FontWeight.bold,
                   fontSize: 28,
                 ),),
           ],
         ),
    );
  }
}
