import 'dart:math';

import 'package:dio/dio.dart';
import 'package:projeto_flutter_v1/models/criar_pessoa_dto.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:uuid/uuid.dart';


// obs: as funcoes de requisicao padrao tem a url
// final request = await dio.get("$apiUrl/pessoas");

// para o projeto firebase tem que ser get("$apiUrl/pessoas.json")
class ApiClient {
  final Dio dio;
  final String apiUrl;
  final _uuid = const Uuid();

  ApiClient({required this.dio, required this.apiUrl});

  Future<List<Pessoa>> get() async {
    final response = await dio.get("$apiUrl/pessoas.json");

    if (response.statusCode == 200 && response.data != null) {
      final data = response.data as Map<String, dynamic>;

      return data.entries.map((entry) {
        final id = entry.key;
        final value = entry.value as Map<String, dynamic>;

        return Pessoa(
          id: id, // ou usar 'id' como String se preferir
          nome: value['nome'] ?? '',
          peso: (value['peso'] ?? 0).toDouble(),
          altura: (value['altura'] ?? 0),
        );
      }).toList();
    }

    return [];
  }

  Future<Pessoa> post(CriarPessoaDto criarPessoa) async {
    // gera um id único no app
    //final idGerado = _uuid.v4();
    final random = Random();
    final idGerado = random.nextInt(1000000).toString().padLeft(6, '0');  // 6 dígitos, com zeros à esquerda


    final response = await dio.put(
      "$apiUrl/pessoas/$idGerado.json",
      data: criarPessoa.toJson(),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Pessoa(
        id: idGerado,
        nome: criarPessoa.nome,
        peso: criarPessoa.peso,
        altura: criarPessoa.altura,
      );
    }

    throw Exception("Erro ao criar pessoa");
  }

  Future<void> delete(Pessoa pessoa) async {
    final response = await dio.delete("$apiUrl/pessoas/${pessoa.id}.json");

    if (response.statusCode != 200) {
      throw Exception("Erro ao deletar pessoa");
    }
  }

  Future<Pessoa> put(Pessoa pessoa) async {
    final response = await dio.put(
      "$apiUrl/pessoas/${pessoa.id}.json",
      data: pessoa.toJson(),
    );

    if (response.statusCode == 200) {
      return pessoa;
    }

    throw Exception("Status code inválido");
  }

  
}

  // Future<List<Pessoa>> get() async {
  //   //
  //   final request = await dio.get("$apiUrl/pessoas.json");

  //   if (request.statusCode == 200) {
  //     final data = request.data;
  //     final pessoasJson = data as List;

  //     return pessoasJson
  //         .map((pessoaJson) => Pessoa.fromJson(pessoaJson))
  //         .toList();
  //   }

  //   throw Exception("Status code invalido");
  // }

  // Future<Pessoa> post(CriarPessoaDto criarPessoa) async {
  //   final request = await dio.post(
  //     "$apiUrl/pessoas.json",
  //     data: criarPessoa.toJson(),
  //   );

  //   if (request.statusCode == 201) {
  //     return Pessoa.fromJson(request.data);
  //   }

  //   throw Exception("Status code invalido");
  // }

  // Future<void> delete(Pessoa pessoa) async {
  //   final request = await dio.delete(
  //     "$apiUrl/pessoas.json/${pessoa.id}",
  //   );

  //   if (request.statusCode != 200) {
  //     throw Exception("Status code inválido");
  //   }
  // }


// Future<Pessoa> put(Pessoa pessoa) async {
  //   final request = await dio.put(
  //     "$apiUrl/pessoas.json/${pessoa.id}",
  //     data: pessoa.toJson(),
  //   );
  //   if (request.statusCode == 200) {
  //     return Pessoa.fromJson(request.data);
  //   }
  //   throw Exception("Status code inválido");
  // }