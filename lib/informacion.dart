import 'package:flutter/material.dart';

class Informacion extends StatelessWidget {
  const Informacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Información del Sistema")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Sistema de Gestion de Biblioteca",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 15),

            Text("Nombre: Lizzy Sanabria"),
            Text("Numero de Cuenta: 0701200500219"),
            Text("Clase: Programacion Multiplataforma"),
            Text("Universidad: UNICAH"),
          ],
        ),
      ),
    );
  }
}
