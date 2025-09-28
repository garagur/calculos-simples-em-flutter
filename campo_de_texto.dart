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
  //  tela simples para testar
  //  label, campo de texto e botâo
  //  ao apertar no botâo, coloca o conteúdo
  // do campo de texto na label
  TextEditingController controlador1 = TextEditingController();
  TextEditingController controlador2 = TextEditingController();
  TextEditingController controlador3 = TextEditingController();
  TextEditingController controlador4 = TextEditingController();

  double varlgaso = 0;
  double varlalcool = 0;
  double rendgaso = 0;
  double rendalco = 0;
  String resposta1 = '';
  double valorrr = 0;
  void windows() {
    // atualizar tela
    setState(() {
      varlgaso = double.parse(controlador1.text);
      varlalcool = double.parse(controlador2.text);
      rendgaso = double.parse(controlador3.text);
      rendalco = double.parse(controlador4.text);

      resposta1 = valorrr.toString();
      if ((varlgaso * rendgaso) > (varlalcool * rendalco)) {
        valorrr = varlgaso * rendgaso;
        resposta1 = (valorrr.toString() + "gasolina é mais melhor recomendo");
      } else {
        valorrr = varlalcool * rendalco;
        resposta1 = (valorrr.toString() + "allcool é mais melhor recomendo");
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
                // objeto para controle de entrada
                controller: controlador1,
                // tipo do teclado virtual
                keyboardType: TextInputType.text,
                // estilo do campo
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
                // objeto para controle de entrada
                controller: controlador2,
                // tipo do teclado virtual
                keyboardType: TextInputType.text,
                // estilo do campo
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "inseri o rendimento com alcool",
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
                // objeto para controle de entrada
                controller: controlador3,
                // tipo do teclado virtual
                keyboardType: TextInputType.text,
                // estilo do campo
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
                // objeto para controle de entrada
                controller: controlador4,
                // tipo do teclado virtual
                keyboardType: TextInputType.text,
                // estilo do campo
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
            // botão normal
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
              child: Text(resposta1, style: TextStyle(fontSize: 40)),
            ),
          ),
        ],
      ),
    );
  }
}
