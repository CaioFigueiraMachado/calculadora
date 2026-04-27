import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Senai',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Calculadora Senai'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _adicionarUm() {
    setState(() {
      _counter++;
    });
  }

  void _diminuirUm() {
    setState(() {
      _counter--;
    });
  }

  void _multiplicarPorDois() {
    setState(() {
      _counter = _counter * 2;
    });
  }

  void _limparContador() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('Calculadora umana:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _limparContador,
            tooltip: 'Limpar',
            child: const Icon(Icons.clear),
          ),
          FloatingActionButton(
            onPressed: _multiplicarPorDois,
            tooltip: 'Multiplique por 2',
            child: const Text('*'),
          ),
          FloatingActionButton(
            onPressed: _diminuirUm,
            tooltip: 'Diminuir',
            child: const Icon(Icons.remove),
          ),
          FloatingActionButton(
            onPressed: _adicionarUm,
            tooltip: 'Adicionar 1',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
