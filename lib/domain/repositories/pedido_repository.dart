import '../entities/pedido.dart';
import '../entities/entidades_maestras.dart';

abstract class PedidoRepository {
  Future<List<Pedido>> getPedidos();
  Future<void> createPedido(Pedido pedido);
  Future<void> updatePedido(Pedido pedido);
  Future<void> deletePedido(int id);
  Future<List<ClienteBasic>> getClientes();
  Future<List<PlatoBasic>> getPlatos();
}