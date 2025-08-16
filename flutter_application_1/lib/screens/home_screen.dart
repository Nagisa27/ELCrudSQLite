import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/nota.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final dbHelper = DatabaseHelper();
  List<Nota> notas = [];

  @override
  void initState() {
    super.initState();
    _loadNotas();
  }

  Future<void> _loadNotas() async {
    final data = await dbHelper.getNotas();
    setState(() {
      notas = data;
    });
  }

  void _deleteNota(int id) async {
    await dbHelper.deleteNota(id);
    _loadNotas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Notas"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: notas.isEmpty
          ? const Center(child: Text("No hay notas aún"))
          : ListView.builder(
              itemCount: notas.length,
              itemBuilder: (context, index) {
                final nota = notas[index];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  elevation: 4,
                  child: ListTile(
                    title: Text(nota.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${nota.contenido}\n${nota.fecha}"),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => EditNoteScreen(nota: nota)),
                            );
                            _loadNotas();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteNota(nota.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddNoteScreen()),
          );
          _loadNotas();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
