import 'package:flutter/material.dart';
import '../data/app_servicios.dart';
import 'citas_screen.dart';
import 'crm_screen.dart';
import 'facturas_screen.dart';
import 'inicio_screen.dart';
import 'ordenes_screen.dart';

class HomeShell extends StatefulWidget {
  final AppServicios app;
  const HomeShell({super.key, required this.app});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _indice = 0;

  AppServicios get app => widget.app;

  void _irA(int i) => setState(() => _indice = i);

  void _refrescar() {
    setState(() {});
    app.guardar(); // cada cambio queda guardado en el teléfono
  }

  @override
  Widget build(BuildContext context) {
    final pantallas = <Widget>[
      InicioScreen(app: app, irA: _irA, alCambiar: _refrescar),
      CitasScreen(app: app, alCambiar: _refrescar),
      CrmScreen(app: app, alCambiar: _refrescar, irA: _irA),
      OrdenesScreen(app: app, alCambiar: _refrescar),
      FacturasScreen(app: app, alCambiar: _refrescar),
    ];

    return Scaffold(
      body: IndexedStack(index: _indice, children: pantallas),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: _irA,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Inicio'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: 'Citas'),
          NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people),
              label: 'CRM'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Órdenes'),
          NavigationDestination(
              icon: Icon(Icons.credit_card_outlined),
              selectedIcon: Icon(Icons.credit_card),
              label: 'Facturas'),
        ],
      ),
    );
  }
}