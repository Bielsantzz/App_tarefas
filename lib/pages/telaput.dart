import 'dart:convert';
 
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
 
class Telaput extends StatefulWidget {
  const Telaput({super.key});
 
  @override
  State<Telaput> createState() => _TelaPutState();
}
 
class _TelaPutState extends State<Telaput> {
  List listaApi = []; //lista que ira armazenar os dados da api
  List controladores = []; //lista que ira armazenar as FOFOQUEIRAS de
  //cada dado
 
  @override  //Reseta o estado inicial da pagina
  void initState() { //Inicia alguma funcao ao abrir a pagina
    super.initState();
    fazerGet();
  }
 
  void fazerGet() async {
    final respostaServidor = await http.get(Uri.parse("https://json-serverds19.onrender.com/tarefas"));
    if(respostaServidor.statusCode == 200){
      final dados = jsonDecode(respostaServidor.body);
      setState(() {
        listaApi = dados;
        for(final item in listaApi){controladores.add(TextEditingController());}
      });
    }
  }
 
  //ID é para saber o item a ser alterado
  //Index é para saber qual variavel FOFOQUEIRA ira mudar este dado
  void fazerPut(final id, int index ) async {
    final respostaServidor = await http.patch(Uri.parse("https://json-serverds19.onrender.com/tarefas/$id"),
    headers: {"Content-Type":"application/json"},
    body: jsonEncode(

    {
      "nome": controladores[index].text //O novo valor da tarefa será o valor da FOFOQUEIRA
    }
    ));
    if(respostaServidor.statusCode == 200){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Dado alterado com sucesso"))
      );
    }
    fazerGet(); //Apos fazer o Put , atualiza em tempo real as alterações com o GET
 
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("Tela Put")),
      body: ListView(
        children: [
          for(final item in listaApi)
          Card(
            child: ListTile(
              leading: Text(item["nome"]),
              subtitle: TextField(controller:controladores[listaApi.indexOf(item)]),
              trailing: TextButton(onPressed: ()=> fazerPut(item["id"], listaApi.indexOf(item)), child: Text("Alterar")),
            )
          )
        ],
      )
    );
  }
}
 