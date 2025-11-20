import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/pedido.dart';
import '../provider/pedido_provider.dart';

class PedidoFormScreen extends StatefulWidget {
  final Pedido? pedido;
  const PedidoFormScreen({super.key, this.pedido});

  @override
  State<PedidoFormScreen> createState() => _PedidoFormScreenState();
}

class _PedidoFormScreenState extends State<PedidoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _mesaCtrl;
  late TextEditingController _clienteIdCtrl;
  late TextEditingController _platoIdCtrl;

  @override
  void initState() {
    super.initState();
    _mesaCtrl = TextEditingController(text: widget.pedido?.numeroMesa.toString() ?? '');
    _clienteIdCtrl = TextEditingController(text: widget.pedido?.clienteId.toString() ?? '');
    _platoIdCtrl = TextEditingController(text: widget.pedido?.platoId.toString() ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.pedido != null;

    return Scaffold(
      appBar: AppBar(title: Text(esEdicion ? 'Editar Pedido' : 'Nuevo Pedido')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _mesaCtrl,
                decoration: const InputDecoration(
                  labelText: 'Número de Mesa',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.table_restaurant),
                ),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _clienteIdCtrl,
                decoration: const InputDecoration(
                  labelText: 'ID Cliente',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _platoIdCtrl,
                decoration: const InputDecoration(
                  labelText: 'ID Plato',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.restaurant_menu),
                ),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _guardar,
                style: FilledButton.styleFrom(padding: const EdgeInsets.all(16)),
                child: Text(esEdicion ? 'ACTUALIZAR' : 'GUARDAR'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      final pedido = Pedido(
        id: widget.pedido?.id,
        numeroMesa: int.parse(_mesaCtrl.text),
        clienteId: int.parse(_clienteIdCtrl.text),
        platoId: int.parse(_platoIdCtrl.text),
      );

      final provider = context.read<PedidoProvider>();
      
      try {
        if (widget.pedido != null) {
          await provider.editarPedido(pedido);
        } else {
          await provider.agregarPedido(pedido);
        }
        if (mounted) Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }
}