import 'package:flutter/material.dart';
import '../models/cliente.dart';

class NuevaOrdenSheet extends StatefulWidget {
  final List<Cliente> clientes;
  const NuevaOrdenSheet({super.key, required this.clientes});

  @override
  State<NuevaOrdenSheet> createState() => _NuevaOrdenSheetState();
}

class _NuevaOrdenSheetState extends State<NuevaOrdenSheet> {
  late Cliente _cliente = widget.clientes.first;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Generar orden de servicio',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<Cliente>(
            initialValue: _cliente,
            decoration: const InputDecoration(labelText: 'Cliente'),
            items: [
              for (final c in widget.clientes)
                DropdownMenuItem(value: c, child: Text(c.nombre)),
            ],
            onChanged: (c) => setState(() => _cliente = c!),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.pop(context, _cliente),
            child: const Text('Generar orden'),
          ),
        ],
      ),
    );
  }
}