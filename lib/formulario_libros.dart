import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioLibros extends StatefulWidget {
  const FormularioLibros({super.key});

  @override
  State<FormularioLibros> createState() => _FormularioLibrosState();
}

class _FormularioLibrosState extends State<FormularioLibros> {
  TextEditingController codigo = TextEditingController();
  TextEditingController titulo = TextEditingController();
  TextEditingController autor = TextEditingController();
  TextEditingController anio = TextEditingController();
  TextEditingController categoria = TextEditingController();

  void guardarLibro() {
    if (codigo.text.isEmpty ||
        titulo.text.isEmpty ||
        autor.text.isEmpty ||
        anio.text.isEmpty ||
        categoria.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complete todos los campos")),
      );
      return;
    }

    if (int.tryParse(anio.text) == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("El año debe ser numérico")));
      return;
    }

    bool existe = libros.any((libro) => libro["codigo"] == codigo.text);

    if (existe) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Código repetido")));
      return;
    }

    libros.add({
      "codigo": codigo.text,
      "titulo": titulo.text,
      "autor": autor.text,
      "año": anio.text,
      "categoria": categoria.text,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Libro guardado")));

    codigo.clear();
    titulo.clear();
    autor.clear();
    anio.clear();
    categoria.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro de Libros")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: codigo,
                decoration: const InputDecoration(
                  labelText: "Codigo del Libro",
                ),
              ),

              TextField(
                controller: titulo,
                decoration: const InputDecoration(labelText: "Titulo"),
              ),

              TextField(
                controller: autor,
                decoration: const InputDecoration(labelText: "Autor"),
              ),

              TextField(
                controller: anio,
                decoration: const InputDecoration(
                  labelText: "Año de Publicación",
                ),
              ),

              TextField(
                controller: categoria,
                decoration: const InputDecoration(labelText: "Categoria"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: guardarLibro,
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
