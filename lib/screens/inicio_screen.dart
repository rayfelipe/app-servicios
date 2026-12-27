import 'package:flutter/material.dart';
import '../data/app_servicios.dart';
import 'enabler_screen.dart';

class InicioScreen extends StatelessWidget {
  final AppServicios app;
  final void Function(int) irA;
  final VoidCallback alCambiar;

  const InicioScreen({
    super.key,
    required this.app,
    required this.irA,
    required this.alCambiar,
  });

  String _fechaHoy() {
    const dias = [
      'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'
    ];
    const meses = [
      'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
      'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre'
    ];
    final hoy = DateTime.now();
    return '${dias[hoy.weekday - 1]} ${hoy.day} de ${meses[hoy.month - 1]}';
  }

  void _nuevaOrden(BuildContext context) {
    final orden = app.generarOrden(app.clientes[1]);
    alCambiar();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Orden OS-${orden.numero} generada')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    final modulos = [
      _Modulo(Icons.receipt_long, 'OMS', () => irA(3)),
      _Modulo(Icons.people, 'CRM', () => irA(2)),
            _Modulo(Icons.extension, 'Enabler', () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EnablerScreen(app: app, alCambiar: alCambiar),
          ),
        );
      }),
      _Modulo(Icons.credit_card, 'Facturación', () => irA(4)),
      _Modulo(Icons.calendar_month, 'Calendario', () => irA(1)),
      _Modulo(Icons.add_circle_outline, 'Nueva orden', () => _nuevaOrden(context)),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text(_fechaHoy(), style: texto.bodySmall),
            Text(
              'Hola, Ray',
              style: texto.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _Kpi('${app.citas.length}', 'Citas hoy')),
                const SizedBox(width: 8),
                Expanded(child: _Kpi('${app.ordenesAbiertas}', 'Órdenes abiertas')),
                const SizedBox(width: 8),
                Expanded(
                  child: _Kpi(
                    '\$${(app.porCobrar / 1000).toStringAsFixed(1)}k',
                    'Por cobrar',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('Módulos', style: texto.titleMedium),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: modulos.map((m) => _ModuloCard(m)).toList(),
            ),
            const SizedBox(height: 20),
            Text('Próximas citas', style: texto.titleMedium),
            const SizedBox(height: 8),
            for (final c in app.citasOrdenadas.take(3))
              Card(
                child: ListTile(
                  title: Text('${c.horaTexto} · ${c.cliente.nombre}'),
                  subtitle: Text(c.tipo),
                  trailing: const Text('Hoy'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Modulo {
  final IconData icono;
  final String nombre;
  final VoidCallback accion;

  _Modulo(this.icono, this.nombre, this.accion);
}

class _ModuloCard extends StatelessWidget {
  final _Modulo modulo;
  const _ModuloCard(this.modulo);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: modulo.accion,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(modulo.icono, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 6),
            Text(
              modulo.nombre,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _Kpi extends StatelessWidget {
  final String valor;
  final String etiqueta;
  const _Kpi(this.valor, this.etiqueta);

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
  valor,
  style: texto.titleLarge?.copyWith(
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.primary,
  ),
),
            Text(etiqueta, style: texto.bodySmall),
          ],
        ),
      ),
    );
  }
}