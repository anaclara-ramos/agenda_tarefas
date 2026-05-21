import 'package:flutter/material.dart';
import 'lista_tipos_page.dart';
import 'lista_tarefas_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Início')),
      drawer: Drawer(
        child: ListView(children: [
          const DrawerHeader(child: Text('Menu')),
          ListTile(
            title: const Text('Tipos de Tarefas'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ListaTiposPage()));
            },
          ),
          ListTile(
            title: const Text('Tarefas'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ListaTarefasPage()));
            },
          ),
        ]),
      ),
      body: const Center(child: Text('Use o menu lateral para navegar.')),
    );
  }
}
