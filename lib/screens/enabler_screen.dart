import 'package:flutter/material.dart';
import '../data/app_servicios.dart';
import '../models/integracion.dart';

class EnablerScreen extends StatefulWidget {
  final AppServicios app;
  final VoidCallback alCambiar;

  const EnablerScreen({super.key, required this.app, required this.alCambiar});

  @override
  State<EnablerScreen> createState() => _EnablerScreenState();
}

class _EnablerScreenState extends State<EnablerScreen> {
  IconData _icono(String nombre) => switch (nombre) {
        'Correo y calendario' => Icons.mail_outline,
        'Pasarela de pagos' => Icons.payments_outlined,
        'ERP externo' => Icons.storage_outlined,
        'WhatsApp Business' => Icons.chat_outlined,
        _ => Icons.extension_outlined,
      };

  Color _color(BuildContext context, EstadoIntegracion estado) =>
      switch (estado) {
        EstadoIntegracion.conectada => Colors.green,
        EstadoIntegracion.pendiente => Colors.orange,
        EstadoIntegracion.sinConfigurar =>
          Theme.of(context).colorScheme.outline,
      };

  void _alternar(Integracion integracion) {
    integracion.alternar();
    setState(() {}); // redibuja esta pantalla
    widget.alCambiar(); // avisa al resto de la app
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final texto = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Enabler')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Integraciones activas: ${app.integracionesActivas} de ${app.integraciones.length}',
            style: texto.bodyMedium,
          ),
          const SizedBox(height: 8),
          for (final i in app.integraciones)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_icono(i.nombre), size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                i.nombre,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(i.descripcion, style: texto.bodySmall),
                            ],
                          ),
                        ),
                        Switch(
                          value: i.conectada,
                          onChanged: (_) => _alternar(i),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: Text(i.estadoTexto),
                      side: BorderSide(color: _color(context, i.estado)),
                      backgroundColor:
                          _color(context, i.estado).withValues(alpha: 0.12),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}