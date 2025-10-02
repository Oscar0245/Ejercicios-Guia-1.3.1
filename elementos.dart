import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lista de elementos',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const ListaPage(),
    );
  }
}

class ListaPage extends StatefulWidget {
  const ListaPage({super.key});

  @override
  State<ListaPage> createState() => _ListaPageState();
}

class _ListaPageState extends State<ListaPage> {
  List<String> elementos = ["Nuevo elemento"];

  void _agregarElemento() {
    setState(() {
      elementos.add("Elemento ${elementos.length + 1}");
    });
  }

  void _eliminarElemento(int index) {
    setState(() {
      elementos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista"), centerTitle: true),
      body: ListView.builder(
        itemCount: elementos.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(elementos[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _eliminarElemento(index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _agregarElemento,
        label: const Text("Agregar"),
        icon: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
