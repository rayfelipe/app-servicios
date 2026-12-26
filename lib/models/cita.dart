import 'cliente.dart';

class Cita {
  Cliente cliente;
  int hora;
  String tipo;

  Cita(this.cliente, this.hora, this.tipo);

  void reagendar() {
    hora = hora >= 18 ? 8 : hora + 1;
  }

  String get horaTexto => '${hora.toString().padLeft(2, '0')}:00';
}