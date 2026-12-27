import 'cliente.dart';

class OrdenDeServicio {
  int numero;
  Cliente cliente;
  String estado;

  OrdenDeServicio(this.numero, this.cliente, {this.estado = 'Pendiente'});

  bool get abierta => estado != 'Cerrada';

  void cerrar() {
    estado = 'Cerrada';
  }
}