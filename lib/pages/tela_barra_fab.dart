import 'package:flutter/material.dart';

class BarraInferiorComFab extends StatefulWidget {
  const BarraInferiorComFab({super.key});

  @override
  _BarraInferiorComFabState createState() => _BarraInferiorComFabState();
}

class _BarraInferiorComFabState extends State<BarraInferiorComFab> {
  int _indiceSelecionado = 2;
  bool _fabExpandido = false;

  void _aoTocarItem(int indice) {
    setState(() {
      _indiceSelecionado = indice;
      _fabExpandido = false;
    });
  }

  void _alternarMenuFab() {
    setState(() {
      _fabExpandido = !_fabExpandido;
    });
  }

  Widget _construirMenuFab() {
    if (!_fabExpandido) return const SizedBox.shrink();

    const espacamentoInferior = 24.0;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: espacamentoInferior),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              mini: true,
              heroTag: "botao1",
              onPressed: () {},
              child: const Icon(Icons.message),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              mini: true,
              heroTag: "botao2",
              onPressed: () {},
              child: const Icon(Icons.email),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              mini: true,
              heroTag: "botao3",
              onPressed: () {},
              child: const Icon(Icons.phone),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final reservaInferior = media.viewPadding.bottom + kBottomNavigationBarHeight + 24;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BottomAppBar com FAB'),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: reservaInferior),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Text(
                  'ABA: ${_indiceSelecionado + 1}',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
              _construirMenuFab(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _alternarMenuFab,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _indiceSelecionado,
          onTap: _aoTocarItem,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.layers), label: 'Isto'),
            BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'É'),
            BottomNavigationBarItem(icon: Icon(Icons.table_chart), label: 'Uma'),
            BottomNavigationBarItem(icon: Icon(Icons.accessible), label: 'Barra'),
            BottomNavigationBarItem(icon: Icon(Icons.accessible), label: 'Inferior'),
          ],
        ),
      ),
    );
  }
}
