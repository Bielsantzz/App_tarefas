import 'dart:convert';

import 'package:flutter/material.dart';
import  "package:http/http.dart" as http;


class TelaPost extends StatefulWidget {
  const TelaPost({super.key});

  @override
  State<TelaPost> createState() => _TelaPostState();
}

class _TelaPostState extends State<TelaPost> {
  TextEditingController valorDigitado = TextEditingController();

void fazerPost() async{
  final respostasServidor = await http.post(
    Uri.parse("https://json-serverds19.onrender.com/tarefas"),
    headers: {"Content-Type":"application/json"},
    body: jsonEncode({
      "nome": valorDigitado.text
    })
  );
  if(respostasServidor.statusCode == 200 || respostasServidor.statusCode == 201){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Dado Enviado")));
}
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("app tarefas")),
       body: Center(
        child: Column(
          children: [
            TextField(controller: valorDigitado),
            TextButton(onPressed: fazerPost, child: Text("fazer post"))
          ],
        ),
       ),
    );
  }
}
