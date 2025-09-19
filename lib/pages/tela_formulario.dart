import 'package:flutter/material.dart';

class TelaFormulario extends StatelessWidget {
  final _controladorNome = TextEditingController();
  final _controladorTelefone = TextEditingController();
  final _controladorDataNascimento = TextEditingController();

  TelaFormulario({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulário Flutter'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controladorNome,
              decoration: const InputDecoration(
                icon: Icon(Icons.person),
                labelText: 'Nome',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controladorTelefone,
              decoration: const InputDecoration(
                icon: Icon(Icons.phone),
                labelText: 'Telefone',
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controladorDataNascimento,
              decoration: const InputDecoration(
                icon: Icon(Icons.calendar_today),
                labelText: 'Data de Nascimento',
              ),
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[400],
              ),
              child: const Text('Enviar'),
            ),
          ],
        ),
      ),
    );
  }
}
