import 'dart:convert';

import 'package:flutter/material.dart';
import  "package:http/http.dart" as http;


class Teladelete extends StatefulWidget {
  const Teladelete({super.key});

  @override
  State<Teladelete> createState() => _TeladeleteState();
}

class _TeladeleteState extends State<Teladelete> {
  List resultado = [];

  @override
  void initState (){ // função para chamar algo ao abrir a tela
  super.initState();
  fazerGet();
  }

  void fazerGet() async{
    final respostasServidor = await http.get(Uri.parse("https://json-serverds19.onrender.com/tarefas"));
    if (respostasServidor.statusCode == 200){
      final dados = jsonDecode(respostasServidor.body);
      setState(() {
        resultado = dados;
      });
    }
  }


  void fazerDelete(final id) async {
    final respostasServidor = await http.delete(Uri.parse("https://json-serverds19.onrender.com/tarefas/$id"));

    if (respostasServidor.statusCode == 200 || respostasServidor.statusCode == 204){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Dado Apagado com sucesso!")));
    }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("app tarefas")),
      body: ListView(
        children: [
          for(final item in resultado)
          Card(
            child: ListTile(
              leading: Text(item["nome"]),
              trailing: GestureDetector(
                onTap: (){fazerDelete(item["id"]);},
                child: Icon(Icons.delete),
            ),
            )
          )
        ],
      ) 
    );
  }
}