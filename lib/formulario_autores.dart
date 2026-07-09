import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioAutores extends StatefulWidget {
  const FormularioAutores({super.key});

  @override
  State<FormularioAutores> createState() => _FormularioAutoresState();
}

class _FormularioAutoresState extends State<FormularioAutores> {
  final nombreController = TextEditingController();
  final apellidoController = TextEditingController();
  final nacionalidadController = TextEditingController();
  final especialidadController = TextEditingController();

  void guardarAutor() {
    if (nombreController.text.isEmpty ||
        apellidoController.text.isEmpty ||
        nacionalidadController.text.isEmpty ||
        especialidadController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Todos los campos son obligatorios")),
      );
      return;
    }

    autores.add({
      "nombre": nombreController.text,
      "apellido": apellidoController.text,
      "nacionalidad": nacionalidadController.text,
      "especialidad": especialidadController.text,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Autor registrado correctamente")),
    );

    nombreController.clear();
    apellidoController.clear();
    nacionalidadController.clear();
    especialidadController.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro de Autores")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: "Nombre"),
            ),
            TextField(
              controller: apellidoController,
              decoration: const InputDecoration(labelText: "Apellido"),
            ),
            TextField(
              controller: nacionalidadController,
              decoration: const InputDecoration(labelText: "Nacionalidad"),
            ),
            TextField(
              controller: especialidadController,
              decoration: const InputDecoration(labelText: "Especialidad"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: guardarAutor,
              child: const Text("Registrar"),
            ),
          ],
        ),
      ),
    );
  }
}
