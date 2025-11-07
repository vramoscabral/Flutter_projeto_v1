import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/mock/generate_people.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:projeto_flutter_v1/widgets/pessoa/custom_person_tile.dart';

// monta a lista de pessoas

class ListaPessoas extends StatelessWidget {
  final List<Pessoa> pessoas;
  const ListaPessoas({super.key, required this.pessoas,});

  @override
  Widget build(BuildContext context) {
    //final pessoas = generatePeople(25); //quando eram gerados aleatoriamente
    if (pessoas.isEmpty) {
      return Center(
        child: Text("Adicione pessoas.",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
      );
    }

    return ListView.builder(
      itemCount: pessoas.length,
      itemBuilder: (context, index) {
        return CustomPersonTile(pessoa: pessoas[index]);
      },
    );
  }
}
