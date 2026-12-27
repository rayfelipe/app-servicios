import 'package:flutter/material.dart';
import '../data/app_servicios.dart';
import '../models/factura.dart';
import '../models/orden_de_servicio.dart';
import 'nueva_factura_sheet.dart';

class FacturasScreen extends StatelessWidget {
  final AppServicios app;
  final VoidCallback alCambiar;

  const FacturasScreen({super.key, required this.app, required this.alCambiar});

  String _dinero(double valor) => '\$${valor.toStringAsFixed(2)}';

  void _aviso(BuildContext context, String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  void _pagar(BuildContext context, Factura factura) {
    factura.pagar();
    alCambiar();
    _aviso(context, '${factura.folio} marcada como pagada');
  }

  Future<void> _facturar(BuildContext context) async {
    final pendientes = app.ordenesPorFacturar;
    if (pendientes.isEmpty) {
      _aviso(context, 'No hay órdenes cerradas por facturar');
      return;
    }
    final datos = await showModalBottomSheet<(OrdenDeServicio, double)>(
      context: context,
      isScrollControlled: true,
      builder: (_) => NuevaFacturaSheet(ordenes: pendientes),
    );
    if (datos == null || !context.mounted) return;
    final factura = app.facturarOrden(datos.$1, datos.$2);
    alCambiar();
    _aviso(context, 'Factura ${factura.folio} generada');
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Facturación')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _facturar(context),
        icon: const Icon(Icons.receipt),
        label: const Text('Facturar orden'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          Text(
            'Por cobrar: ${_dinero(app.porCobrar)} · Cobrado: ${_dinero(app.cobrado)}',
            style: texto.bodyMedium,
          ),
          const SizedBox(height: 8),
          for (final f in app.facturas)
            Card(
              child: ListTile(
                title: Text(
                  '${f.folio} · ${_dinero(f.monto)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  f.pagada
                      ? f.cliente.nombre
                      : '${f.cliente.nombre} · Toca para marcar pagada',
                ),
                onTap: f.pagada ? null : () => _pagar(context, f),
                trailing: Chip(
                  label: Text(f.pagada ? 'Pagada' : 'Por cobrar'),
                  side: BorderSide(
                    color: f.pagada ? Colors.green : Colors.orange,
                  ),
                  backgroundColor: (f.pagada ? Colors.green : Colors.orange)
                      .withValues(alpha: 0.12),
                ),
              ),
            ),
        ],
      ),
    );
  }
}