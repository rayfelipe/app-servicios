import '../models/cita.dart';
import '../models/cliente.dart';
import '../models/factura.dart';
import '../models/integracion.dart';
import '../models/orden_de_servicio.dart';

class AppServicios {
  final List<Cliente> clientes = [];
  final List<Cita> citas = [];
  final List<OrdenDeServicio> ordenes = [];
  final List<Factura> facturas = [];
  final List<Integracion> integraciones = [];

  int _siguienteOrden = 1043;
  int _siguienteFactura = 2211;

  AppServicios();

  // Datos de ejemplo, los mismos del prototipo
  factory AppServicios.demo() {
    final app = AppServicios();

    final ferreteria = Cliente('Ferretería Norte', 'Cliente activo');
    final clinica = Cliente('Clínica Dental Sol', 'Prospecto');
    final grupoMar = Cliente('Grupo Mar', 'Cliente activo');
    final cafe = Cliente('Café Alameda', 'Cliente activo');
    app.clientes.addAll([ferreteria, clinica, grupoMar, cafe]);

    app.citas.addAll([
      Cita(ferreteria, 9, 'Visita técnica'),
      Cita(clinica, 11, 'Instalación'),
      Cita(grupoMar, 14, 'Seguimiento'),
      Cita(cafe, 16, 'Revisión'),
    ]);

    app.ordenes.addAll([
      OrdenDeServicio(1042, ferreteria, estado: 'En curso'),
      OrdenDeServicio(1041, grupoMar),
      OrdenDeServicio(1039, cafe, estado: 'Cerrada'),
    ]);

    app.facturas.addAll([
      Factura('F-2210', cafe, 3100),
      Factura('F-2209', grupoMar, 8750),
      Factura('F-2208', ferreteria, 12400, pagada: true),
    ]);

    app.integraciones.addAll([
      Integracion('Correo y calendario', 'Sincroniza tus citas',
          EstadoIntegracion.conectada),
      Integracion('Pasarela de pagos', 'Cobro de facturas',
          EstadoIntegracion.pendiente),
      Integracion('ERP externo', 'Órdenes y clientes',
          EstadoIntegracion.sinConfigurar),
      Integracion('WhatsApp Business', 'Recordatorios a clientes',
          EstadoIntegracion.sinConfigurar),
    ]);

    return app;
  }

  List<Cita> get citasOrdenadas {
    final copia = [...citas];
    copia.sort((a, b) => a.hora.compareTo(b.hora));
    return copia;
  }

  int get ordenesAbiertas => ordenes.where((o) => o.abierta).length;

  int get integracionesActivas => integraciones.where((i) => i.conectada).length;

  double get porCobrar =>
      facturas.where((f) => !f.pagada).fold(0.0, (suma, f) => suma + f.monto);

  double get cobrado =>
      facturas.where((f) => f.pagada).fold(0.0, (suma, f) => suma + f.monto);

  // Órdenes cerradas que todavía no tienen factura
  List<OrdenDeServicio> get ordenesPorFacturar => ordenes
      .where((o) =>
          !o.abierta && !facturas.any((f) => f.ordenNumero == o.numero))
      .toList();

  OrdenDeServicio generarOrden(Cliente cliente) {
    final orden = OrdenDeServicio(
      _siguienteOrden++,
      cliente,
      estado: 'Pendiente',
    );
    ordenes.insert(0, orden);
    return orden;
  }

  Factura facturarOrden(OrdenDeServicio orden, double monto) {
    final factura = Factura(
      'F-${_siguienteFactura++}',
      orden.cliente,
      monto,
      ordenNumero: orden.numero,
    );
    facturas.insert(0, factura);
    return factura;
  }

  List<Cliente> buscarClientes(String texto) {
    return clientes
        .where((c) => c.nombre.toLowerCase().contains(texto.toLowerCase()))
        .toList();
  }
}