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
  final TextEditingController _mesaCtrl = TextEditingController();
  
  int? _selectedClienteId;
  int? _selectedPlatoId;

  @override
  void initState() {
    super.initState();
    
    if (widget.pedido != null) {
      _mesaCtrl.text = widget.pedido!.numeroMesa.toString();
      _selectedClienteId = widget.pedido!.clienteId;
      _selectedPlatoId = widget.pedido!.platoId;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PedidoProvider>().cargarDatosFormulario();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PedidoProvider>();
    final esEdicion = widget.pedido != null;

    return Scaffold(
      appBar: AppBar(title: Text(esEdicion ? 'Editar Pedido' : 'Nuevo Pedido')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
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
                    const SizedBox(height: 20),
                    
                    DropdownButtonFormField<int>(
                      value: _selectedClienteId,
                      decoration: const InputDecoration(
                        labelText: 'Seleccionar Cliente',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      items: provider.clientes.map((cliente) {
                        return DropdownMenuItem(
                          value: cliente.id,
                          child: Text(cliente.nombre),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => _selectedClienteId = val),
                      validator: (val) => val == null ? 'Debe seleccionar un cliente' : null,
                    ),
                    const SizedBox(height: 20),

                    DropdownButtonFormField<int>(
                      value: _selectedPlatoId,
                      decoration: const InputDecoration(
                        labelText: 'Seleccionar Plato',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.restaurant_menu),
                      ),
                      items: provider.platos.map((plato) {
                        return DropdownMenuItem(
                          value: plato.id,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(plato.nombre),
                              Text(
                                'S/. ${plato.precio}', 
                                style: TextStyle(color: Colors.grey[600], fontSize: 12)
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => _selectedPlatoId = val),
                      validator: (val) => val == null ? 'Debe seleccionar un plato' : null,
                    ),

                    const SizedBox(height: 30),
                    FilledButton(
                      onPressed: () => _guardar(provider),
                      style: FilledButton.styleFrom(padding: const EdgeInsets.all(16)),
                      child: Text(esEdicion ? 'ACTUALIZAR' : 'GUARDAR'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  void _guardar(PedidoProvider provider) async {
    if (_formKey.currentState!.validate()) {
      final pedido = Pedido(
        id: widget.pedido?.id,
        numeroMesa: int.parse(_mesaCtrl.text),
        clienteId: _selectedClienteId!,
        platoId: _selectedPlatoId!,
      );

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