import 'cliente.dart';

class Factura {
  String folio;
  Cliente cliente;
  double monto;
  bool pagada;

  Factura(this.folio, this.cliente, this.monto, {this.pagada = false});
}