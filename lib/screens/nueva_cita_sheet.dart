import 'package:flutter/material.dart';
import '../models/cita.dart';
import '../models/cliente.dart';

class NuevaCitaSheet extends StatefulWidget {
  final List<Cliente> clientes;
  final Cliente? clienteInicial;
  const NuevaCitaSheet({
    super.key,
    required this.clientes,
    this.clienteInicial,
  });

  @override
  State<NuevaCitaSheet> createState() => _NuevaCitaSheetState();
}

class _NuevaCitaSheetState extends State<NuevaCitaSheet> {
  late Cliente _cliente = widget.clienteInicial ?? widget.clientes.first;
  int _hora = 9;
  String _tipo = 'Visita técnica';

  static const _tipos = [
    'Visita técnica',
    'Instalación',
    'Seguimiento',
    'Revisión',
  ];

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
          Text('Nueva cita', style: Theme.of(context).textTheme.titleLarge),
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
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _hora,
            decoration: const InputDecoration(labelText: 'Hora'),
            items: [
              for (var h = 8; h <= 18; h++)
                DropdownMenuItem(
                  value: h,
                  child: Text('${h.toString().padLeft(2, '0')}:00'),
                ),
            ],
            onChanged: (h) => setState(() => _hora = h!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _tipo,
            decoration: const InputDecoration(labelText: 'Tipo de cita'),
            items: [
              for (final t in _tipos)
                DropdownMenuItem(value: t, child: Text(t)),
            ],
            onChanged: (t) => setState(() => _tipo = t!),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.pop(context, Cita(_cliente, _hora, _tipo)),
            child: const Text('Guardar cita'),
          ),
        ],
      ),
    );
  }
}