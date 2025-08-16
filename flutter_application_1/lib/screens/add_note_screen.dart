import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/nota.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  _AddNoteScreenState createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  final tituloController = TextEditingController();
  final contenidoController = TextEditingController();

  final dbHelper = DatabaseHelper();

  void _saveNote() async {
    if (_formKey.currentState!.validate()) {
      final nota = Nota(
        titulo: tituloController.text,
        contenido: contenidoController.text,
        fecha: DateTime.now().toString().split(' ')[0],
      );
      await dbHelper.insertNota(nota);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Nota"), backgroundColor: Colors.deepPurple),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: tituloController,
                decoration: const InputDecoration(labelText: "Título"),
                validator: (v) => v!.isEmpty ? "Ingrese un título" : null,
              ),
              TextFormField(
                controller: contenidoController,
                decoration: const InputDecoration(labelText: "Contenido"),
                validator: (v) => v!.isEmpty ? "Ingrese contenido" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                onPressed: _saveNote,
                child: const Text("Guardar"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
