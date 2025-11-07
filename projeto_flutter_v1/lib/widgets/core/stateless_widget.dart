import 'package:flutter/material.dart';
import 'stateful_widget.dart';

//chamada do widget com estado alteravel
class MeuStateless extends StatefulWidget {
  const MeuStateless({super.key});

  @override
  State<MeuStateless> createState() => _MeuStatelessState();
}

//aqui ha um inteiro que é incrementado a cada clique
class _MeuStatelessState extends State<MeuStateless> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      //dois atributos para alinhar o botao e o texto
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Contagem de cliques: $contador",
              style: TextStyle(fontSize: 24, color: Colors.cyanAccent),
            ),
          ],
        ),
        SizedBox(height: 15),
        ElevatedButton(
          onPressed: () {
            // o setstate faz com que a tela receba o estado onde o valor é incrementado
            setState(() {
              contador++;
              print("clique numero $contador");
            });
          },
          child: Text("clique aqui"),
        ),
        //aqui é chamado um outro widget com outro
        NovoStatefulWidget(
          callback: () {
            setState(() {
              contador++;
              print("clique numero $contador");
            });
          },
        ),
      ],
    );
  }
}
