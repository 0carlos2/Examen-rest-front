import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/pedido.dart';
import '../provider/pedido_provider.dart';
import 'pedido_screens.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PedidoProvider>().cargarPedidos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PedidoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos Restaurante'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null
              ? Center(child: Text('Error: ${provider.error}'))
              : ListView.builder(
                  itemCount: provider.pedidos.length,
                  padding: const EdgeInsets.all(8),
                  itemBuilder: (context, index) {
                    final pedido = provider.pedidos[index];
                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          child: Text(
                            '${pedido.numeroMesa}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(pedido.nombrePlato ?? 'Plato desconocido', 
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('Cliente: ${pedido.nombreCliente}\nPrecio: S/. ${pedido.precioPlato}'),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _navegarFormulario(context, pedido),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _confirmarEliminar(context, provider, pedido.id!),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navegarFormulario(context, null),
        label: const Text('Nuevo Pedido'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _navegarFormulario(BuildContext context, Pedido? pedido) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PedidoFormScreen(pedido: pedido)),
    );
  }

  void _confirmarEliminar(BuildContext context, PedidoProvider provider, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar'),
        content: const Text('¿Estás seguro de eliminar este pedido?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              provider.eliminarPedido(id);
              Navigator.pop(ctx);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}