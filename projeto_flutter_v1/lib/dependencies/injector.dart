import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:projeto_flutter_v1/controllers/pessoa_controller.dart';
import 'package:projeto_flutter_v1/controllers/theme_controller.dart';
import 'package:projeto_flutter_v1/services/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> injector() async {
  final i = GetIt.instance;
  
  // https://app-flutter-crud-default-rtdb.firebaseio.com  endpoint do projeto virtual firebase
  // pra rodar localmente so trocar link pra http://192.168.15.13:3000

  // e tambem deve se alterar as funcoes http do api client pra /pessoas.json
  i.registerFactory(
    () => ApiClient(dio: Dio(), apiUrl: "https://app-flutter-crud-default-rtdb.firebaseio.com"),
  );

  i.registerSingleton<SharedPreferences>(await SharedPreferences.getInstance());

  i.registerSingleton<PessoaController>(PessoaController(apiClient: i<ApiClient>()));

  i.registerSingleton<ThemeController>(ThemeController(
    sharedPreferences: i(),
  ));
}