//  campo de texto e botão
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(const Formulario());
}

class Formulario extends StatelessWidget {
  const Formulario({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: "Campo de Texto", home: Pensando());
  }
}

class Pensando extends StatefulWidget {
  const Pensando({super.key});

  @override
  State<Pensando> createState() => _PensandoState();
}

class _PensandoState extends State<Pensando> {

  TextEditingController controlador1 = TextEditingController();
  TextEditingController controlador2 = TextEditingController();
  TextEditingController controlador3 = TextEditingController();
  TextEditingController controlador4 = TextEditingController();

  double varlorgasolina = 0;
  double varloretanol = 0;
  double rendimentogasolina = 0;
  double renddimentoetanol = 0;
  double valorcalc = 0;
  String Resposta = '';
  void windows() {

    setState(() {
      varlorgasolina = double.parse(controlador1.text);
      varloretanol = double.parse(controlador2.text);
      rendimentogasolina = double.parse(controlador3.text);
      renddimentoetanol = double.parse(controlador4.text);
      if ((varlorgasolina * rrendimentogasolina ) > (varloretanol * renddimentoetanol)) {
        valorcalc = varlorgasolina * rendimentogasolina ;
        resposta = (valorrr.toString() + "gasolina é o recomendado");
      } else {
        valorcalc = varloretanol * renddimentoetanol;
        Resposta = (valorrr.toString() + "etanol é o recomendado");
      }
      ;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text("programa de conpensasao de tipo de combustivel")),
      body: Column(
        children: [
          Expanded(
            child: Card(
              margin: EdgeInsets.all(10),
              child: TextField(
                controller: controlador1,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "inseri o rendimento com gasolina",
                  icon: Icon(Icons.account_tree_sharp, color: Colors.green),
                ),

                style: TextStyle(fontSize: 20, color: Colors.purple),
              ),
            ),
          ),
          Expanded(
            child: Card(
              margin: EdgeInsets.all(10),
              child: TextField(
                controller: controlador2,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "inseri o rendimento com etanol",
                  icon: Icon(Icons.account_tree_sharp, color: Colors.green),
                ),

                style: TextStyle(fontSize: 20, color: Colors.purple),
              ),
            ),
          ),
          Expanded(
            child: Card(
              margin: EdgeInsets.all(10),
              child: TextField(
                controller: controlador3,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "inseri o valor da gasolina",
                  icon: Icon(Icons.account_tree_sharp, color: Colors.green),
                ),

                style: TextStyle(fontSize: 20, color: Colors.purple),
              ),
            ),
          ),
          Expanded(
            child: Card(
              margin: EdgeInsets.all(10),
              child: TextField(
                controller: controlador4,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "inseri o valor do etanol",
                  icon: Icon(Icons.account_tree_sharp, color: Colors.green),
                ),

                style: TextStyle(fontSize: 20, color: Colors.purple),
              ),
            ),
          ),
          Expanded(
            child: SizedBox.expand(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: TextButton(
                  onPressed: windows,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    textStyle: TextStyle(
                      color: Colors.purple,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: Text("Clique aqui"),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: Text(Resposta, style: TextStyle(fontSize: 40)),
            ),
          ),
        ],
      ),
    );
  }
}
