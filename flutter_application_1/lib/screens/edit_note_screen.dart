import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/nota.dart';

class EditNoteScreen extends StatefulWidget {
  final Nota nota;
  const EditNoteScreen({super.key, required this.nota});

  @override
  _EditNoteScreenState createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController tituloController;
  late TextEditingController contenidoController;

  final dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    tituloController = TextEditingController(text: widget.nota.titulo);
    contenidoController = TextEditingController(text: widget.nota.contenido);
  }

  void _updateNote() async {
    if (_formKey.currentState!.validate()) {
      final updatedNota = Nota(
        id: widget.nota.id,
        titulo: tituloController.text,
        contenido: contenidoController.text,
        fecha: DateTime.now().toString().split(' ')[0],
      );
      await dbHelper.updateNota(updatedNota);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Editar Nota"), backgroundColor: Colors.deepPurple),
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
                onPressed: _updateNote,
                child: const Text("Actualizar"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
