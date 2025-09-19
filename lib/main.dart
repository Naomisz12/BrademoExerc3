import 'package:flutter/material.dart';
import 'package:flutter_app/pages/tela_barra_fab.dart';
import 'package:flutter_app/pages/tela_formulario.dart';
import 'package:flutter_app/pages/tela_tarefas.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercicios da aula 05',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      //home: TelaFormulario(),
      home: const BarraInferiorComFab(),
      //home: const AppTarefas(),
    );
  }
}

