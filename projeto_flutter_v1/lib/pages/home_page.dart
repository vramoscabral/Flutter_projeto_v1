import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:projeto_flutter_v1/controllers/pessoa_controller.dart';
import 'package:projeto_flutter_v1/controllers/theme_controller.dart';
//import 'package:projeto_flutter_v1/extensions/string_extensions.dart';
import 'package:projeto_flutter_v1/routes/routes.dart';
import 'package:projeto_flutter_v1/states/messages_states.dart';
import 'package:projeto_flutter_v1/widgets/pessoa/lista_pessoas.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //final PessoaController pessoaController = PessoaController(); instanciado com injector no main.dart
  final PessoaController pessoaController = GetIt.instance<PessoaController>();
  final ThemeController themeController = GetIt.instance<ThemeController>();

  @override
  void initState() {
    pessoaController.listarPessoas();
    themeController.mensagemNotifier.addListener(_onThemeMensagem);
    pessoaController.mensagemNotifier.addListener(_onPessoaMensagem);
    super.initState();
  }

  void _onPessoaMensagem() {
    final value = pessoaController.mensagemNotifier.value;

    ScaffoldMessenger.of(context).clearSnackBars();
    if (value is SuccessMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.lightGreenAccent,
          content: Text(value.message),
        ),
      );
    } else if (value is ErrorMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(value.message),
        ),
      );
    }

    //print(pessoaController.mensagemNotifier.value);
  }

  void _onThemeMensagem() {
    final value = themeController.mensagemNotifier.value;
    ScaffoldMessenger.of(context).clearSnackBars();

    if (value is SuccessMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.lightGreenAccent,
          content: Text(value.message, style: TextStyle(color: Colors.black)),
        ),
      );
    } else if (value is ErrorMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(value.message),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: 8, width: 16);
    return Scaffold(
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Switch(
              value: themeController.darkTheme,
              onChanged: (value) {
                themeController.toggleTheme(value);
                setState(() {});
              },
            ),
            gap,
            Text("Tema escuro"),
          ],
        ),
      ),
      appBar: AppBar(title: Text("Tela inicial.")),
      body: ListenableBuilder(
        listenable: pessoaController,
        builder: (context, child) {
          if (pessoaController.loading) {
            return Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListaPessoas(pessoas: pessoaController.pessoas),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightGreen,
        onPressed: () {
          Navigator.of(context).pushNamed(Routes.criarPessoaPage);

          // if (result != null) {
          //   final pessoaDto = result as CriarPessoaDto;

          //   pessoaController.adicionarPessoa(pessoaDto);

          //   setState(() {});
          // }

          // print("${result}");
          // //context.pushNamed(Routes.criarPessoaPage);
          // Navigator.of(context).push(
          //   MaterialPageRoute(
          //     builder: (context) {
          //       return NovaPagina();
          //     },
          //   ),
          // );
        },
        child: Icon(
          Icons.add,
          color: Theme.of(context).iconTheme.color,
          ),
      ),
    );
  }

  @override
  void dispose() {
    themeController.mensagemNotifier.removeListener(_onThemeMensagem);
    pessoaController.mensagemNotifier.removeListener(_onPessoaMensagem);
    super.dispose();
  }
}
