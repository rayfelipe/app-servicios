import 'package:flutter/material.dart';
import '../data/app_servicios.dart';
import '../models/orden_de_servicio.dart';

class OrdenesScreen extends StatelessWidget {
  final AppServicios app;
  final VoidCallback alCambiar;

  const OrdenesScreen({super.key, required this.app, required this.alCambiar});

  Color _colorEstado(String estado) {
    switch (estado) {
      case 'Cerrada':
        return Colors.green;
      case 'En curso':
        return Colors.blue;
      default:
        return Colors.orange; // Pendiente
    }
  }

  void _avanzar(BuildContext context, OrdenDeServicio orden) {
    orden.avanzar();
    alCambiar();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('OS-${orden.numero}: ${orden.estado}')),
      );
  }

  void _reabrir(BuildContext context, OrdenDeServicio orden) {
    orden.reabrir();
    alCambiar();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('OS-${orden.numero} reabierta: Pendiente')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    final abiertas = app.ordenesAbiertas;
    final cerradas = app.ordenes.where((o) => !o.abierta).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Órdenes de servicio')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Abiertas: $abiertas · Cerradas: $cerradas',
            style: texto.bodyMedium,
          ),
          const SizedBox(height: 8),
          if (app.ordenes.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(child: Text('Todavía no hay órdenes')),
            ),
          for (final o in app.ordenes)
            Card(
              child: ListTile(
                title: Text(
                  'OS-${o.numero}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${o.cliente.nombre} · ${o.siguienteAccion}'),
                onTap: o.abierta ? () => _avanzar(context, o) : null,
                onLongPress: !o.abierta ? () => _reabrir(context, o) : null,
                trailing: Chip(
                  label: Text(o.estado),
                  side: BorderSide(color: _colorEstado(o.estado)),
                  backgroundColor:
                      _colorEstado(o.estado).withValues(alpha: 0.12),
                ),
              ),
            ),
        ],
      ),
    );
  }
}