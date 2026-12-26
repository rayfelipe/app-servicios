import '../models/cita.dart';
import 'nueva_cita_sheet.dart';
import 'package:flutter/material.dart';
import '../data/app_servicios.dart';

class CitasScreen extends StatelessWidget {
  final AppServicios app;
  final VoidCallback alCambiar;

  const CitasScreen({super.key, required this.app, required this.alCambiar});

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime.now();
    final lunes = hoy.subtract(Duration(days: hoy.weekday - 1));
    const nombres = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    final colores = Theme.of(context).colorScheme;

       return Scaffold(
      appBar: AppBar(title: const Text('Calendario')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final cita = await showModalBottomSheet<Cita>(
            context: context,
            isScrollControlled: true,
            builder: (_) => NuevaCitaSheet(clientes: app.clientes),
          );
          if (cita != null) {
            app.citas.add(cita);
            alCambiar();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Nueva cita'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(
            height: 72,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 7,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final dia = lunes.add(Duration(days: i));
                final esHoy = i == hoy.weekday - 1;
                final colorTexto = esHoy ? colores.onPrimary : colores.onSurface;
                return Container(
                  width: 52,
                  decoration: BoxDecoration(
                    color: esHoy ? colores.primary : colores.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(nombres[i], style: TextStyle(color: colorTexto)),
                      Text(
                        '${dia.day}',
                        style: TextStyle(
                          color: colorTexto,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          for (final c in app.citasOrdenadas)
            Card(
              child: ListTile(
                title: Text('${c.horaTexto} · ${c.cliente.nombre}'),
                subtitle: Text(c.tipo),
                trailing: TextButton(
                  onPressed: () {
                    c.reagendar();
                    alCambiar();
                  },
                  child: const Text('Reagendar'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}