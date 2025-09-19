import 'package:flutter/material.dart';

class AppTarefas extends StatelessWidget {
  const AppTarefas({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Notas de Tarefas',
      home: TelaTarefas(),
    );
  }
}

class TelaTarefas extends StatefulWidget {
  const TelaTarefas({super.key});

  @override
  _TelaTarefasState createState() => _TelaTarefasState();
}

class _TelaTarefasState extends State<TelaTarefas> {
  List<Tarefa> tarefas = List.generate(
    5,
    (index) => Tarefa(
      titulo: 'Tarefa 2022-07-09 | ${index + 1}',
      completo: false,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text("Ver tarefas completas"),
            ),
            const SizedBox(height: 16),
            Text(
              'Você tem ${tarefas.where((t) => !t.completo).length} tarefas incompletas',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: tarefas.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.yellow[700],
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(
                        tarefas[index].titulo,
                        style: const TextStyle(fontSize: 14),
                      ),
                      trailing: Checkbox(
                        value: tarefas[index].completo,
                        onChanged: (bool? value) {
                          setState(() {
                            tarefas[index].completo = value ?? false;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Informação'),
              content: const Text('Você está no App de Notas de Tarefas'),
              actions: [
                TextButton(
                  child: const Text('Fechar'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Tarefa {
  String titulo;
  bool completo;

  Tarefa({required this.titulo, this.completo = false});
}