import 'package:flutter/material.dart';
import 'datos_globales.dart';

class ListadoAutores extends StatelessWidget {
  const ListadoAutores({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listado de Autores")),
      body: autores.isEmpty
          ? const Center(child: Text("No hay autores registrados"))
          : ListView.builder(
              itemCount: autores.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(
                      "${autores[index]['nombre']} ${autores[index]['apellido']}",
                    ),
                    subtitle: Text(
                      "Nacionalidad: ${autores[index]['nacionalidad']}\n"
                      "Especialidad: ${autores[index]['especialidad']}",
                    ),
                  ),
                );
              },
            ),
    );
  }
}
