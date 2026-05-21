import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class FormTarefaPage extends StatefulWidget {
  final Map<String, dynamic>? tarefa;
  const FormTarefaPage({super.key, this.tarefa});
  @override
  State<FormTarefaPage> createState() => _State();
}

class _State extends State<FormTarefaPage> {
  late final TextEditingController _desc;
  late final TextEditingController _obs;
  late final TextEditingController _inicio;
  late final TextEditingController _fim;
  List<Map<String, dynamic>> _tipos = [];
  int? _tipoId;

  String _fmtDt(String iso) {
    final dt = DateTime.parse(iso);
    return '${dt.day.toString().padLeft(2,'0')}/${dt.month.toString().padLeft(2,'0')}/${dt.year} '
        '${dt.hour.toString().padLeft(2,'0')}:${dt.minute.toString().padLeft(2,'0')}';
  }

  DateTime? _parseDt(String s) {
    try {
      final p = s.trim().split(RegExp(r'[/ :]'));
      return DateTime(int.parse(p[2]), int.parse(p[1]), int.parse(p[0]),
          int.parse(p[3]), int.parse(p[4]));
    } catch (_) {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    final t = widget.tarefa;
    _desc = TextEditingController(text: t?['descricao'] ?? '');
    _obs = TextEditingController(text: t?['observacao'] ?? '');
    final agora = DateTime.now();
    _inicio = TextEditingController(text: t != null ? _fmtDt(t['inicio']) : _fmtDt(agora.toIso8601String()));
    _fim = TextEditingController(text: t != null ? _fmtDt(t['fim']) : _fmtDt(agora.add(const Duration(hours: 1)).toIso8601String()));
    _tipoId = t?['tipo_id'];
    DB.getTipos().then((lista) => setState(() => _tipos = List.from(lista)));
  }

  void _salvar() async {
    if (_desc.text.trim().isEmpty) return;
    final inicio = _parseDt(_inicio.text);
    final fim = _parseDt(_fim.text);
    if (inicio == null || fim == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data/hora inválida. Use dd/MM/yyyy HH:mm')),
      );
      return;
    }
    final dados = {
      'descricao': _desc.text.trim(),
      'inicio': inicio.toIso8601String(),
      'fim': fim.toIso8601String(),
      'observacao': _obs.text.trim(),
      'tipo_id': _tipoId,
    };
    if (widget.tarefa == null) {
      await DB.insertTarefa(dados);
    } else {
      await DB.updateTarefa(widget.tarefa!['id'], dados);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.tarefa == null ? 'Nova Tarefa' : 'Editar Tarefa')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(controller: _desc, decoration: const InputDecoration(labelText: 'Descrição')),
          const SizedBox(height: 12),
          TextField(controller: _inicio, decoration: const InputDecoration(labelText: 'Início (dd/MM/yyyy HH:mm)'), keyboardType: TextInputType.datetime),
          const SizedBox(height: 12),
          TextField(controller: _fim, decoration: const InputDecoration(labelText: 'Fim (dd/MM/yyyy HH:mm)'), keyboardType: TextInputType.datetime),
          const SizedBox(height: 12),
          TextField(controller: _obs, decoration: const InputDecoration(labelText: 'Observação')),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            value: _tipoId,
            decoration: const InputDecoration(labelText: 'Tipo de Tarefa'),
            items: [
              const DropdownMenuItem(value: null, child: Text('Nenhum')),
              ..._tipos.map((tp) => DropdownMenuItem(value: tp['id'] as int, child: Text(tp['nome']))),
            ],
            onChanged: (v) => setState(() => _tipoId = v),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _salvar, child: const Text('Salvar')),
        ]),
      ),
    );
  }
}
