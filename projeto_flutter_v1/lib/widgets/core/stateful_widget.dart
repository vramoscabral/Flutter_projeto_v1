import 'package:flutter/material.dart';

class NovoStatefulWidget extends StatefulWidget {
  final void Function() callback;

  const NovoStatefulWidget({super.key, required this.callback});

  @override
  State<NovoStatefulWidget> createState() => _NovoStatefulWidgetState();
}

class _NovoStatefulWidgetState extends State<NovoStatefulWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {
            widget.callback();
          },
          child: Text("clique em baixo"),
        ),
      ],
    );
  }
}