import 'package:flutter/material.dart';
import 'package:projeto_flutter_v1/states/messages_states.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  final SharedPreferences sharedPreferences;
  bool darkTheme = false;
  ValueNotifier<MessagesStates> mensagemNotifier = ValueNotifier(
    IddleMessage(),
  );

  ThemeController({required this.sharedPreferences});

  void toggleTheme(bool value) async {
    try {
      darkTheme = !darkTheme;
      await sharedPreferences.setBool("theme", darkTheme);
      mensagemNotifier.value = SuccessMessage(
        message: "Tema mudado para ${darkTheme ? 'escuro' : 'claro'}.",
      );
    } on Exception catch (error) {
      mensagemNotifier.value = ErrorMessage(message: error.toString());
    }
    notifyListeners();
  }

  Future<void> getTheme() async {
    final theme = sharedPreferences.getBool("theme");

    if (theme != null) {
      darkTheme = theme;
      notifyListeners();
    }
  }
}
