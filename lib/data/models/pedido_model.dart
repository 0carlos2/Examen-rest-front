import '../../domain/entities/pedido.dart';

class PedidoModel extends Pedido {
  PedidoModel({
    super.id,
    required super.numeroMesa,
    super.nombreCliente,
    super.nombrePlato,
    super.precioPlato,
    required super.clienteId,
    required super.platoId,
  });

  factory PedidoModel.fromJson(Map<String, dynamic> json) {
    return PedidoModel(
      id: json['id'],
      numeroMesa: json['numeroMesa'],
      nombreCliente: json['nombreCliente'],
      nombrePlato: json['nombrePlato'],
      precioPlato: json['precioPlato'],
      clienteId: json['clienteId'],
      platoId: json['platoId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'numeroMesa': numeroMesa,
      'clienteId': clienteId,
      'platoId': platoId,
      if (id != null) 'id': id,
    };
  }
}