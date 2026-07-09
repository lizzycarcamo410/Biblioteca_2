import 'package:flutter/material.dart';
import 'datos_globales.dart';

class DatosGlobalesPage extends StatelessWidget {
  const DatosGlobalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Datos Globales")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Libros (${libros.length})",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            ...libros.map(
              (libro) => Card(child: ListTile(title: Text(libro.toString()))),
            ),

            const SizedBox(height: 20),

            Text(
              "Usuarios (${usuarios.length})",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            ...usuarios.map(
              (usuario) =>
                  Card(child: ListTile(title: Text(usuario.toString()))),
            ),

            const SizedBox(height: 20),

            Text(
              "Préstamos (${prestamos.length})",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            ...prestamos.map(
              (prestamo) =>
                  Card(child: ListTile(title: Text(prestamo.toString()))),
            ),
          ],
        ),
      ),
    );
  }
}
