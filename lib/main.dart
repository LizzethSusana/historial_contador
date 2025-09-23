import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Historial del contador',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Counter con Historial'),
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
  final List<int> _historial = [];
  bool _mostrarHistorial = false;

  void _incrementCounter() {
    setState(() {
      _counter++;
      _historial.add(_counter);
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
        _historial.add(_counter);
      }
    });
  }

  void _toggleHistorial() {
    setState(() {
      _mostrarHistorial = !_mostrarHistorial;
    });
  }

  void _clearHistorial() {
    setState(() {
      _historial.clear();
    });
  }

  Widget _getHistorial() {
    if (_historial.isEmpty) {
      return const Text(
        "No hay historial todavía.",
        style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
      );
    }
    return Expanded(
      child: ListView.builder(
        itemCount: _historial.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.history, color: Colors.deepPurple),
              title: Text("Valor: ${_historial[index]}"),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: _toggleHistorial,
            icon: Icon(
              _mostrarHistorial ? Icons.visibility_off : Icons.visibility,
            ),
            tooltip: _mostrarHistorial ? "Ocultar historial" : "Mostrar historial",
          ),
          IconButton(
            onPressed: _clearHistorial,
            icon: const Icon(Icons.delete),
            tooltip: "Limpiar historial",
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          Center(
            child: Column(
              children: [
                const Text(
                  'Contador actual:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 15),
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.deepPurple.withOpacity(0.2),
                  child: Text(
                    '$_counter',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (_mostrarHistorial) ...[
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Historial",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            _getHistorial(),
          ],
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: _decrementCounter,
              icon: const Icon(Icons.remove_circle, size: 32),
              color: Colors.red,
              tooltip: 'Decrementar',
            ),
            IconButton(
              onPressed: _incrementCounter,
              icon: const Icon(Icons.add_circle, size: 32),
              color: Colors.green,
              tooltip: 'Incrementar',
            ),
          ],
        ),
      ),
    );
  }
}
