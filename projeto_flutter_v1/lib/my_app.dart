import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:projeto_flutter_v1/controllers/theme_controller.dart';
import 'package:projeto_flutter_v1/routes/router.dart';
import 'package:projeto_flutter_v1/routes/routes.dart';
import 'package:projeto_flutter_v1/themes/themes.dart';

//widget da tela de cima do app
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeController themeController = GetIt.instance<ThemeController>();
  @override
  void initState() {
    super.initState();
    themeController.getTheme();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, child) {
        return MaterialApp(
          //nome da aba no navegador
          title: 'Flutter Demo',
          //configuracao do tema do app
          theme: themeController.darkTheme == false ? lightTheme : darkTheme,
          //scaffold é a estrutura basica de um design de tela
          initialRoute: Routes.initialRoute,
          routes: routes,
        );
      },
    );
  }
}
