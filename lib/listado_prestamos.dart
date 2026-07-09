import 'package:flutter/material.dart';
import 'datos_globales.dart';

class ListadoPrestamos extends StatelessWidget {
  const ListadoPrestamos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listado de Préstamos")),
      body: ListView.builder(
        itemCount: prestamos.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Código Préstamo: ${prestamos[index]["codigoPrestamo"]}",
                  ),

                  Text("Código Libro: ${prestamos[index]["codigoLibro"]}"),

                  Text("Usuario: ${prestamos[index]["usuario"]}"),

                  Text("Fecha Préstamo: ${prestamos[index]["fechaPrestamo"]}"),

                  Text(
                    "Fecha Devolución: ${prestamos[index]["fechaDevolucion"]}",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
