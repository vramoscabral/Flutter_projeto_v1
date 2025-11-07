import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/dependencies/injector.dart';
import 'package:projeto_flutter_v1/my_app.dart';
//import 'package:projeto_flutter_v1/models/pessoa.dart';
//import 'package:projeto_flutter_v1/widgets/pessoa_list_tile.dart';
//import 'package:projeto_flutter_v1/widgets/lista_pessoas.dart';
//import 'widgets/stateful_widget.dart';
//import 'widgets/stateless_widget.dart';

//executador
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injector();
  runApp(const MyApp());
}
