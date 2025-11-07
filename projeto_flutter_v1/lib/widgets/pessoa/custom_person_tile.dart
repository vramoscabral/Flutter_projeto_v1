import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/extensions/string_extensions.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:projeto_flutter_v1/widgets/core/custom_tile.dart';
import 'package:projeto_flutter_v1/widgets/pessoa/pessoa_dialog.dart';

// constroi a informacao do elemento da lista
class CustomPersonTile extends StatelessWidget {
  final Pessoa pessoa;
  const CustomPersonTile({
    super.key,
    required this.pessoa,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTile(
      onTap: () {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return PessoaDialog(pessoa: pessoa);
          },
        );
      },
      color: Theme.of(context).primaryColor,
      leading: Text("Id: ${pessoa.id}"),
      title: Text(pessoa.nome, style: TextStyle(fontSize: 20)),
      subTitle: Text("Peso: ${pessoa.peso.paraPeso()}"),
      trailing: Text("Altura: ${pessoa.altura.paraAltura()}"),
    );
  }
}
