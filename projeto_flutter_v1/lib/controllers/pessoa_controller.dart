import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/models/criar_pessoa_dto.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:projeto_flutter_v1/services/api_client.dart';
import 'package:projeto_flutter_v1/states/messages_states.dart';

class PessoaController extends ChangeNotifier {
  List<Pessoa> _pessoas = [];
  List<Pessoa> get pessoas => _pessoas;

  final ApiClient apiClient;

  ValueNotifier<MessagesStates> mensagemNotifier = ValueNotifier(
    IddleMessage(),
  );

  bool _loading = false;

  PessoaController({required this.apiClient});
  bool get loading => _loading;

  void listarPessoas() async {
    _loading = true;
    notifyListeners();
    try {
      await Future.delayed(Duration(seconds: 1));
      final pessoas = await apiClient.get();
      _pessoas = pessoas;
    } on Exception catch (error) {
      mensagemNotifier.value = ErrorMessage(message: "Ocorreu um erro ao buscar pessoas.");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> adicionarPessoa(CriarPessoaDto criarPessoa) async {
    try {
      final pessoa = await apiClient.post(criarPessoa);

      _pessoas.add(pessoa);
      mensagemNotifier.value = SuccessMessage(
        message: "Pessoa n: ${pessoa.id} adicionada com sucesso.",
      );
    } on Exception catch (_) {
      mensagemNotifier.value = SuccessMessage(
        message: "Erro ao adicionar pessoa.",
      );
    } finally {
      notifyListeners();
    }
  }

  Future<void> atualizarPessoa(Pessoa criarPessoa) async {
    try {
      final pessoa = await apiClient.put(criarPessoa);

      final pessoaIndex = _pessoas.indexWhere((e) => e.id == pessoa.id);

      _pessoas[pessoaIndex] = pessoa;

      mensagemNotifier.value = SuccessMessage(
        message: "Pessoa n: ${pessoa.id} atualizada com sucesso.",
      );
    } on Exception catch (_) {
      mensagemNotifier.value = SuccessMessage(
        message: "Erro ao atualizar pessoa.",
      );
    } finally {
      notifyListeners();
    }
  }

  Future<void> removerPessoa(Pessoa pessoa) async {
    try {
      await apiClient.delete(pessoa);

      _pessoas.remove(pessoa);
      mensagemNotifier.value = SuccessMessage(
        message: "Pessoa n: ${pessoa.id} removida com sucesso.",
      );
    } on Exception catch (_) {
    } finally {
      notifyListeners();
    }
  }
}
