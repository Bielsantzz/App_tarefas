import 'dart:convert';

import 'package:apptarefas/pages/pagedelete.dart';
import 'package:apptarefas/pages/telalocal.dart';
import 'package:apptarefas/pages/telaput.dart';
import 'package:apptarefas/telapost.dart';
import 'package:flutter/material.dart';
import  "package:http/http.dart" as http;

class TelaGet extends StatefulWidget {
  const TelaGet({super.key});

  @override
  State<TelaGet> createState() => _TelaGetState();
}

class _TelaGetState extends State<TelaGet> {
  String resultado = ""; //variavel para receber a tarefa

  void fazerGet() async {
    final respostasServidor = await http.get(Uri.parse("https://json-serverds19.onrender.com/tarefas"));
    if(respostasServidor.statusCode == 200){
      final dados = jsonDecode(respostasServidor.body);
      setState(() {
        resultado = dados[1]["nome"];
      });
    }
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text("app tarefas")),
    body: Center(
      child: Column(
        children: [
          Text(resultado),

          TextButton(
            onPressed: fazerGet,
            child: Text("Fazer get"),
          ),

          TextButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> Teladelete()),
              );
            },
            child: Text("ir para delete"),
          ),

                      TextButton(
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => TelaPost()),
                          );
                        },
                        child: Text("ir para post"),
                      ),

                      TextButton(
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Telaput()),
                          );
                        },
                        child: Text("ir para Put"),
                      ),

                      TextButton(
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Telalocal()),
                          );
                        },
                        child: Text("ir para Local"),
                      ),
        ],
      ),
    ),
  );
}}