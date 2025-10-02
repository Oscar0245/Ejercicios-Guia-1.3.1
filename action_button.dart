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
      title: 'Contador',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SERVICIO NACIONAL DE APRENDIZAJE - SENA"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text("El botón se ha pulsado $_contador veces"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _contador++;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}