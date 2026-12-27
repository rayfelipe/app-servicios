import 'package:flutter/material.dart';
import '../models/orden_de_servicio.dart';

class NuevaFacturaSheet extends StatefulWidget {
  final List<OrdenDeServicio> ordenes;
  const NuevaFacturaSheet({super.key, required this.ordenes});

  @override
  State<NuevaFacturaSheet> createState() => _NuevaFacturaSheetState();
}

class _NuevaFacturaSheetState extends State<NuevaFacturaSheet> {
  late OrdenDeServicio _orden = widget.ordenes.first;
  final _montoCtrl = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _montoCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    final monto = double.tryParse(_montoCtrl.text.trim());
    if (monto == null || monto <= 0) {
      setState(() => _error = 'Escribe un monto mayor a 0');
      return;
    }
    Navigator.pop(context, (_orden, monto));
  }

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
          Text('Facturar orden', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          DropdownButtonFormField<OrdenDeServicio>(
            initialValue: _orden,
            decoration: const InputDecoration(labelText: 'Orden cerrada'),
            items: [
              for (final o in widget.ordenes)
                DropdownMenuItem(
                  value: o,
                  child: Text('OS-${o.numero} · ${o.cliente.nombre}'),
                ),
            ],
            onChanged: (o) => setState(() => _orden = o!),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _montoCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Monto',
              prefixText: '\$ ',
              errorText: _error,
            ),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _guardar,
            child: const Text('Generar factura'),
          ),
        ],
      ),
    );
  }
}