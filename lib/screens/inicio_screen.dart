import 'package:flutter/material.dart';
import '../data/app_servicios.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final AppServicios app = AppServicios.demo();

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

  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  void _nuevaOrden() {
    final orden = app.generarOrden(app.clientes[1]);
    setState(() {});
    _aviso('Orden OS-${orden.numero} generada');
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    final modulos = [
      _Modulo(Icons.receipt_long, 'OMS', () => _aviso('OMS: próximamente')),
      _Modulo(Icons.people, 'CRM', () => _aviso('CRM: próximamente')),
      _Modulo(Icons.extension, 'Enabler', () => _aviso('Enabler: próximamente')),
      _Modulo(Icons.credit_card, 'Facturación', () => _aviso('Facturación: próximamente')),
      _Modulo(Icons.calendar_month, 'Calendario', () => _aviso('Calendario: próximamente')),
      _Modulo(Icons.add_circle_outline, 'Nueva orden', _nuevaOrden),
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
            Icon(modulo.icono, size: 28),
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
              style: texto.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(etiqueta, style: texto.bodySmall),
          ],
        ),
      ),
    );
  }
}