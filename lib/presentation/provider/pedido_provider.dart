import 'package:flutter/material.dart';
import '../../domain/entities/pedido.dart';
import '../../domain/repositories/pedido_repository.dart';

class PedidoProvider extends ChangeNotifier {
  final PedidoRepository repository;

  PedidoProvider({required this.repository});

  List<Pedido> _pedidos = [];
  bool _isLoading = false;
  String? _error;

  List<Pedido> get pedidos => _pedidos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> cargarPedidos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _pedidos = await repository.getPedidos();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> agregarPedido(Pedido pedido) async {
    try {
      await repository.createPedido(pedido);
      await cargarPedidos();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> editarPedido(Pedido pedido) async {
    try {
      await repository.updatePedido(pedido);
      await cargarPedidos();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> eliminarPedido(int id) async {
    try {
      await repository.deletePedido(id);
      await cargarPedidos();
    } catch (e) {
      rethrow;
    }
  }
}