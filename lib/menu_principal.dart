import 'package:flutter/material.dart';
import 'formulario_libros.dart';
import 'formulario_usuarios.dart';
import 'formulario_prestamos.dart';
import 'listado_prestamos.dart';
import 'informacion.dart';
import 'datos_globales_muestra.dart';
import 'formulario_autores.dart';
import 'listado_autores.dart';

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sistema Biblioteca")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioLibros(),
                  ),
                );
              },
              child: const Text("Registro de Libros"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioUsuarios(),
                  ),
                );
              },
              child: const Text("Registro de Usuarios"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioPrestamos(),
                  ),
                );
              },
              child: const Text("Registro de Préstamos"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListadoPrestamos(),
                  ),
                );
              },
              child: const Text("Listado de Préstamos"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Informacion()),
                );
              },
              child: const Text("Información"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DatosGlobalesPage(),
                  ),
                );
              },
              child: const Text("Datos Globales"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioAutores(),
                  ),
                );
              },
              child: const Text("Registrar Autor"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListadoAutores(),
                  ),
                );
              },
              child: const Text("Listado de Autores"),
            ),
          ],
        ),
      ),
    );
  }
}
