import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import 'form_tipo_page.dart';

class ListaTiposPage extends StatefulWidget {
  const ListaTiposPage({super.key});
  @override
  State<ListaTiposPage> createState() => _State();
}

class _State extends State<ListaTiposPage> {
  List<Map<String, dynamic>> _tipos = [];

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await DB.getTipos();
    setState(() => _tipos = List<Map<String, dynamic>>.from(lista));
  }

  void _abrir([Map<String, dynamic>? tipo]) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => FormTipoPage(tipo: tipo)));
    _carregar();
  }

  void _excluir(int id) async {
    await DB.deleteTipo(id);
    _carregar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tipos de Tarefas')),
      body: ListView.builder(
        itemCount: _tipos.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(_tipos[i]['nome']),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(icon: const Icon(Icons.edit), onPressed: () => _abrir(_tipos[i])),
            IconButton(icon: const Icon(Icons.delete), onPressed: () => _excluir(_tipos[i]['id'])),
          ]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _abrir(),
      ),
    );
  }
}
