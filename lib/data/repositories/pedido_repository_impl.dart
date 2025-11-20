import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/pedido.dart';
import '../../domain/entities/entidades_maestras.dart';
import '../../domain/repositories/pedido_repository.dart';
import '../models/pedido_model.dart';

class PedidoRepositoryImpl implements PedidoRepository {

  final String baseUrl = 'http://10.40.29.182:8080/api'; 

  @override
  Future<List<Pedido>> getPedidos() async {

    final response = await http.get(Uri.parse('$baseUrl/pedidos'));
    if (response.statusCode == 200) {
      final List<dynamic> body = json.decode(response.body);
      return body.map((e) => PedidoModel.fromJson(e)).toList();
    } else {
      throw Exception('Error al cargar pedidos');
    }
  }

  
  @override
  Future<void> createPedido(Pedido pedido) async {
     final model = PedidoModel(
      numeroMesa: pedido.numeroMesa,
      clienteId: pedido.clienteId,
      platoId: pedido.platoId,
    );
    final response = await http.post(Uri.parse('$baseUrl/pedidos'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(model.toJson()));
    if (response.statusCode != 201) throw Exception('Error al crear');
  }
  
  @override
  Future<void> updatePedido(Pedido pedido) async {
     final model = PedidoModel(
      id: pedido.id,
      numeroMesa: pedido.numeroMesa,
      clienteId: pedido.clienteId,
      platoId: pedido.platoId,
    );
    final response = await http.put(Uri.parse('$baseUrl/pedidos/${pedido.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(model.toJson()));
    if (response.statusCode != 200) throw Exception('Error al actualizar');
  }

  @override
  Future<void> deletePedido(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/pedidos/$id'));
    if (response.statusCode != 204) throw Exception('Error al eliminar');
  }

  @override
  Future<List<ClienteBasic>> getClientes() async {
    final response = await http.get(Uri.parse('$baseUrl/maestros/clientes'));
    if (response.statusCode == 200) {
      final List<dynamic> body = json.decode(response.body);
      return body.map((e) => ClienteBasic(id: e['id'], nombre: e['nombre'])).toList();
    } else {
      throw Exception('Error al cargar clientes');
    }
  }

  @override
  Future<List<PlatoBasic>> getPlatos() async {
    final response = await http.get(Uri.parse('$baseUrl/maestros/platos'));
    if (response.statusCode == 200) {
      final List<dynamic> body = json.decode(response.body);
      return body.map((e) => PlatoBasic(
        id: e['id'], 
        nombre: e['nombre'], 
        precio: (e['precio'] as num).toDouble()
      )).toList();
    } else {
      throw Exception('Error al cargar platos');
    }
  }
}