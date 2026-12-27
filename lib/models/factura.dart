import 'cliente.dart';

class Factura {
  String folio;
  Cliente cliente;
  double monto;
  bool pagada;
  int? ordenNumero; // orden de la que salió, si aplica

  Factura(
    this.folio,
    this.cliente,
    this.monto, {
    this.pagada = false,
    this.ordenNumero,
  });

  void pagar() {
    pagada = true;
  }
}