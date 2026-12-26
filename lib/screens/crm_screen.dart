import 'package:flutter/material.dart';
import '../data/app_servicios.dart';

class CrmScreen extends StatefulWidget {
  final AppServicios app;
  const CrmScreen({super.key, required this.app});

  @override
  State<CrmScreen> createState() => _CrmScreenState();
}

class _CrmScreenState extends State<CrmScreen> {
  String _texto = '';

  @override
  Widget build(BuildContext context) {
    final resultados = widget.app.buscarClientes(_texto);

    return Scaffold(
      appBar: AppBar(title: const Text('CRM')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar cliente…',
                border: OutlineInputBorder(),
              ),
              onChanged: (valor) => setState(() => _texto = valor),
            ),
          ),
          Expanded(
            child: resultados.isEmpty
                ? const Center(child: Text('Sin resultados'))
                : ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      for (final c in resultados)
                        Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text(c.nombre[0])),
                            title: Text(c.nombre),
                            subtitle: Text(c.estado),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}