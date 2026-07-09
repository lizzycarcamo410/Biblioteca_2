import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioUsuarios extends StatefulWidget {
  const FormularioUsuarios({super.key});

  @override
  State<FormularioUsuarios> createState() => _FormularioUsuariosState();
}

class _FormularioUsuariosState extends State<FormularioUsuarios> {
  TextEditingController identidad = TextEditingController();
  TextEditingController nombre = TextEditingController();
  TextEditingController telefono = TextEditingController();
  TextEditingController correo = TextEditingController();

  void guardarUsuario() {
    if (identidad.text.isEmpty ||
        nombre.text.isEmpty ||
        telefono.text.isEmpty ||
        correo.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complete todos los campos")),
      );
      return;
    }

    bool existe = usuarios.any((u) => u["identidad"] == identidad.text);

    if (existe) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Usuario ya registrado")));
      return;
    }

    usuarios.add({
      "identidad": identidad.text,
      "nombre": nombre.text,
      "telefono": telefono.text,
      "correo": correo.text,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Usuario guardado")));

    identidad.clear();
    nombre.clear();
    telefono.clear();
    correo.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro de Usuarios")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: identidad,
                decoration: const InputDecoration(
                  labelText: "Número de Identidad",
                ),
              ),

              TextField(
                controller: nombre,
                decoration: const InputDecoration(labelText: "Nombre Completo"),
              ),

              TextField(
                controller: telefono,
                decoration: const InputDecoration(labelText: "Teléfono"),
              ),

              TextField(
                controller: correo,
                decoration: const InputDecoration(
                  labelText: "Correo Electrónico",
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: guardarUsuario,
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
