import 'cliente.dart';

class OrdenDeServicio {
  int numero;
  Cliente cliente;
  String estado;

  OrdenDeServicio(this.numero, this.cliente, {this.estado = 'Pendiente'});

  bool get abierta => estado != 'Cerrada';

  // Texto de ayuda según el estado; null si ya no hay nada que hacer
  String? get siguienteAccion {
    switch (estado) {
      case 'Pendiente':
        return 'Toca para iniciar';
      case 'En curso':
        return 'Toca para cerrar';
      default:
        return null;
    }
  }

  void avanzar() {
    switch (estado) {
      case 'Pendiente':
        estado = 'En curso';
        break;
      case 'En curso':
        estado = 'Cerrada';
        break;
    }
  }
}