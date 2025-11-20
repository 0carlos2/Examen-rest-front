import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositories/pedido_repository_impl.dart';
import 'presentation/provider/pedido_provider.dart';
import 'presentation/screen/home_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inyección de dependencias
    final pedidoRepository = PedidoRepositoryImpl();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PedidoProvider(repository: pedidoRepository),
        ),
      ],
      child: MaterialApp(
        title: 'Examen UPeU',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}