import 'package:flutter/material.dart';
import '../../domain/entities/pedido.dart';
import '../../domain/entities/entidades_maestras.dart';
import '../../domain/repositories/pedido_repository.dart';

class PedidoProvider extends ChangeNotifier {
  final PedidoRepository repository;

  PedidoProvider({required this.repository});

  List<Pedido> _pedidos = [];
  List<ClienteBasic> _clientes = [];
  List<PlatoBasic> _platos = [];
  
  bool _isLoading = false;
  String? _error;

  List<Pedido> get pedidos => _pedidos;
  List<ClienteBasic> get clientes => _clientes;
  List<PlatoBasic> get platos => _platos;
  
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

  Future<void> cargarDatosFormulario() async {
    _isLoading = true;
    notifyListeners();
    try {
      final responses = await Future.wait([
        repository.getClientes(),
        repository.getPlatos(),
      ]);
      _clientes = responses[0] as List<ClienteBasic>;
      _platos = responses[1] as List<PlatoBasic>;
    } catch (e) {
      _error = "Error cargando listas: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> agregarPedido(Pedido pedido) async {
    await repository.createPedido(pedido);
    await cargarPedidos();
  }

  Future<void> editarPedido(Pedido pedido) async {
    await repository.updatePedido(pedido);
    await cargarPedidos();
  }

  Future<void> eliminarPedido(int id) async {
    await repository.deletePedido(id);
    await cargarPedidos();
  }
}