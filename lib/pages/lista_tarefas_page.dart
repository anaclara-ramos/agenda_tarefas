import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import 'form_tarefa_page.dart';

class ListaTarefasPage extends StatefulWidget {
  const ListaTarefasPage({super.key});
  @override
  State<ListaTarefasPage> createState() => _State();
}

class _State extends State<ListaTarefasPage> {
  List<Map<String, dynamic>> _tarefas = [];

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await DB.getTarefas();
    setState(() => _tarefas = List<Map<String, dynamic>>.from(lista));
  }

  void _abrir([Map<String, dynamic>? t]) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => FormTarefaPage(tarefa: t)));
    _carregar();
  }

  void _excluir(int id) async {
    await DB.deleteTarefa(id);
    _carregar();
  }

  String _fmt(String iso) {
    final dt = DateTime.parse(iso);
    return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} '
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tarefas')),
      body: ListView.builder(
        itemCount: _tarefas.length,
        itemBuilder: (_, i) {
          final t = _tarefas[i];
          return ListTile(
            title: Text(t['descricao']),
            subtitle: Text('${_fmt(t['inicio'])} → ${_fmt(t['fim'])}\nTipo: ${t['tipo_nome'] ?? 'Nenhum'}'),
            isThreeLine: true,
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(icon: const Icon(Icons.edit), onPressed: () => _abrir(t)),
              IconButton(icon: const Icon(Icons.delete), onPressed: () => _excluir(t['id'])),
            ]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _abrir(),
      ),
    );
  }
}
