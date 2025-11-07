import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:projeto_flutter_v1/controllers/pessoa_controller.dart';
import 'package:projeto_flutter_v1/extensions/string_extensions.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:projeto_flutter_v1/routes/routes.dart';
import 'package:projeto_flutter_v1/widgets/core/default_dialog_container.dart';

class PessoaDialog extends StatelessWidget {
  final Pessoa pessoa;
  const PessoaDialog({super.key, required this.pessoa});

  @override
  Widget build(BuildContext context) {
    //final PessoaController pessoaController = PessoaController(); instanciado com injector no main.dart
    final PessoaController pessoaController =
        GetIt.instance<PessoaController>();
    return AlertDialog(
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(200, 200, 0, 0),
              ),
              onPressed: () async {
                await pessoaController.removerPessoa(pessoa);
                if (context.mounted) Navigator.of(context).pop();
              },
              child: Text("Excluir", style: TextStyle(color: Colors.black)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(244, 240, 224, 0),
              ),
              onPressed: () {
                Navigator.of(context).pushNamed(Routes.criarPessoaPage, 
                arguments: {
                  "pessoa": pessoa,
                });
              },
              child: Text("Editar", style: TextStyle(color: Colors.black)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Fechar", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ],
      content: IntrinsicHeight(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Informações do usuário",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            DefaultDialogContainer(widget: Text("Id: ${pessoa.id}")),
            DefaultDialogContainer(widget: Text("Nome: ${pessoa.nome}")),
            DefaultDialogContainer(
              widget: Text("Peso: ${pessoa.peso.paraPeso()}"),
            ),
            DefaultDialogContainer(
              widget: Text("Altura: ${pessoa.altura.paraAltura()}"),
            ),
            //SizedBox(height: 6), o botao de fechar foi pra actions ent n e necessario
          ],
        ),
      ),
    );
  }
}
