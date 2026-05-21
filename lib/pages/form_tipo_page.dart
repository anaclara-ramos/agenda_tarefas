import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class FormTipoPage extends StatefulWidget {
  final Map<String, dynamic>? tipo;
  const FormTipoPage({super.key, this.tipo});
  @override
  State<FormTipoPage> createState() => _State();
}

class _State extends State<FormTipoPage> {
  late final TextEditingController _nome;

  @override
  void initState() {
    super.initState();
    _nome = TextEditingController(text: widget.tipo?['nome'] ?? '');
  }

  void _salvar() async {
    if (_nome.text.trim().isEmpty) return;
    if (widget.tipo == null) {
      await DB.insertTipo(_nome.text.trim());
    } else {
      await DB.updateTipo(widget.tipo!['id'], _nome.text.trim());
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.tipo == null ? 'Novo Tipo' : 'Editar Tipo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _nome, decoration: const InputDecoration(labelText: 'Nome')),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _salvar, child: const Text('Salvar')),
        ]),
      ),
    );
  }
}
