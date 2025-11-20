class Pedido {
  final int? id;
  final int numeroMesa;
  final String? nombreCliente;
  final String? nombrePlato;
  final double? precioPlato;
  final int clienteId;
  final int platoId;

  Pedido({
    this.id,
    required this.numeroMesa,
    this.nombreCliente,
    this.nombrePlato,
    this.precioPlato,
    required this.clienteId,
    required this.platoId,
  });
}