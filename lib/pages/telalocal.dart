import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Telalocal extends StatefulWidget {
  const Telalocal({super.key});

  @override
  State<Telalocal> createState() => _TelalocalState();
}

class _TelalocalState extends State<Telalocal> {
  List <String> nomes = [];
  
  TextEditingController valorDigitado = TextEditingController();

  @override
    void initState() {
      super.initState();
      carregarDados();
    }

    void carregarDados() async {
      final dados = await SharedPreferences.getInstance();
      setState(() {
        nomes = dados.getStringList("nomes") ?? [];
      });
    }

    void criarDado() async {
      final dados = await SharedPreferences.getInstance();
      setState(() {
        nomes.add(valorDigitado.text);  
      });  
      await dados.setStringList("nomes", nomes);
      carregarDados();
      
    }

    void deletarDado(int index) async {
      final dados = await SharedPreferences.getInstance();
      setState(() {
        nomes.removeAt(index);
      });
    await dados.setStringList("nomes", nomes);
    }
    


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tela local")),
      body: ListView(
        children: [
          TextField(controller: valorDigitado),
          TextButton(onPressed: criarDado, child: Text("Criar Dado")),
          for(final item in nomes)
          Card(
            child: ListTile(
              leading: Text(item),
              trailing: TextButton(onPressed: ()=> deletarDado(nomes.indexOf(item)), child: Text("Deletar")),
            )
          )
        ],
      ),
    );
  }
}