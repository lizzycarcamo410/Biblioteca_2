import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioPrestamos extends StatefulWidget {
  const FormularioPrestamos({super.key});

  @override
  State<FormularioPrestamos> createState() => _FormularioPrestamosState();
}

class _FormularioPrestamosState extends State<FormularioPrestamos> {
  TextEditingController codigoPrestamo = TextEditingController();
  TextEditingController codigoLibro = TextEditingController();
  TextEditingController usuario = TextEditingController();
  TextEditingController fechaPrestamo = TextEditingController();
  TextEditingController fechaDevolucion = TextEditingController();

  void guardarPrestamo() {
    if (codigoPrestamo.text.isEmpty ||
        codigoLibro.text.isEmpty ||
        usuario.text.isEmpty ||
        fechaPrestamo.text.isEmpty ||
        fechaDevolucion.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complete todos los campos")),
      );
      return;
    }

    bool existe = prestamos.any(
      (p) => p["codigoPrestamo"] == codigoPrestamo.text,
    );

    if (existe) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Código de préstamo repetido")),
      );
      return;
    }

    prestamos.add({
      "codigoPrestamo": codigoPrestamo.text,
      "codigoLibro": codigoLibro.text,
      "usuario": usuario.text,
      "fechaPrestamo": fechaPrestamo.text,
      "fechaDevolucion": fechaDevolucion.text,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Préstamo guardado")));

    codigoPrestamo.clear();
    codigoLibro.clear();
    usuario.clear();
    fechaPrestamo.clear();
    fechaDevolucion.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro de Préstamos")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: codigoPrestamo,
                decoration: const InputDecoration(
                  labelText: "Código del Préstamo",
                ),
              ),

              TextField(
                controller: codigoLibro,
                decoration: const InputDecoration(
                  labelText: "Código del Libro",
                ),
              ),

              TextField(
                controller: usuario,
                decoration: const InputDecoration(
                  labelText: "Nombre del Usuario",
                ),
              ),

              TextField(
                controller: fechaPrestamo,
                decoration: const InputDecoration(
                  labelText: "Fecha del Préstamo",
                ),
              ),

              TextField(
                controller: fechaDevolucion,
                decoration: const InputDecoration(
                  labelText: "Fecha de Devolución",
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: guardarPrestamo,
                child: const Text("Guardar"),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Regresar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
