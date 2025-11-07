import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/models/pessoa.dart';
import 'package:projeto_flutter_v1/pages/home_page.dart';
import 'package:projeto_flutter_v1/pages/criar_pessoa_page.dart';
import 'package:projeto_flutter_v1/routes/routes.dart';

Map<String, WidgetBuilder> routes = {
  Routes.initialRoute: (BuildContext context) => const HomePage(),
  Routes.criarPessoaPage: (BuildContext context) {
    final params = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final pessoa = params?["pessoa"] as Pessoa?;
    return CriarPessoaPage(
      pessoa: pessoa,
    );
}
};