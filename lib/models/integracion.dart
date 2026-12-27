enum EstadoIntegracion { conectada, pendiente, sinConfigurar }

class Integracion {
  String nombre;
  String descripcion;
  EstadoIntegracion estado;

  Integracion(this.nombre, this.descripcion, this.estado);

  bool get conectada => estado == EstadoIntegracion.conectada;

  String get estadoTexto => switch (estado) {
        EstadoIntegracion.conectada => 'Conectado',
        EstadoIntegracion.pendiente => 'Pendiente',
        EstadoIntegracion.sinConfigurar => 'Sin configurar',
      };

  void alternar() {
    estado = conectada
        ? EstadoIntegracion.sinConfigurar
        : EstadoIntegracion.conectada;
  }
}