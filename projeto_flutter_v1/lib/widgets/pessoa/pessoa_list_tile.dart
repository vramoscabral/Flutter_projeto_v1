import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/extensions/string_extensions.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';

//widget que cria o elemento da lista, o card

class PessoaListTile extends StatefulWidget {
  final Pessoa pessoa;
  const PessoaListTile({super.key, required this.pessoa});

  @override
  State<PessoaListTile> createState() => _PessoaListTileState();
}

class _PessoaListTileState extends State<PessoaListTile> {
  @override
  void initState() {
    print("Iniciando pessoa: ${widget.pessoa.id}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color.fromARGB(200, 200, 0, 0),
      child: ListTile(
        leading: Text("Id: ${widget.pessoa.id}"),
        title: Text(widget.pessoa.nome),
        subtitle: Text("Peso: ${widget.pessoa.peso.paraPeso()} Kg"),
        trailing: Text("Altura: ${widget.pessoa.altura.paraAltura()} cm"),
      ),
    );
  }

  @override
  void dispose() {
    print("removendo pessoa: ${widget.pessoa.id}");
    super.dispose();
  }
}
