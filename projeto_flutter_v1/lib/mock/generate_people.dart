import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:faker/faker.dart';

// gera a lista randomica de pessoas
List<Pessoa> generatePeople(int quant) {
  return List.generate(
    quant,
    (index) => Pessoa(
      id: index.toString(),
      nome: faker.person.name(),
      altura: faker.randomGenerator.integer(200, min: 130),
      peso: faker.randomGenerator.decimal(min:50, scale: 100),
    ),
  );
}
