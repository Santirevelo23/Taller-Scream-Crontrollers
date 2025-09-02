import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pedidos Restaurante',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: MenuPage(),
    );
  }
}

class MenuPage extends StatefulWidget {
  @override
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final StreamController<Map<String, int>> _pedidoController =
      StreamController<Map<String, int>>.broadcast();

  final List<String> _menu = [
    "🍔 Hamburguesa",
    "🍕 Pizza",
    "🌭 Perro Caliente",
    "🥗 Ensalada",
    "🍗 Pollo Frito",
    "🍣 Sushi",
    "🥪 Sándwich",
    "🍜 Ramen",
    "🥩 Carne Asada",
    "🍰 Pastel"
  ];

  final Map<String, int> _contadorPedidos = {};

  void _agregarPedido(String producto) {
    _contadorPedidos[producto] = (_contadorPedidos[producto] ?? 0) + 1;
    _pedidoController.sink.add(Map.from(_contadorPedidos)); // actualizar stream
  }

  @override
  void dispose() {
    _pedidoController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🍴 Restaurante - Pedidos en tiempo real"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: ListView.builder(
              itemCount: _menu.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.fastfood, color: Colors.orange),
                  title: Text(_menu[index]),
                  trailing: ElevatedButton(
                    onPressed: () => _agregarPedido(_menu[index]),
                    child: Text("Pedir"),
                  ),
                );
              },
            ),
          ),
          Divider(thickness: 2),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Pedidos pendientes",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 1,
            child: StreamBuilder<Map<String, int>>(
              stream: _pedidoController.stream,
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("Aún no hay pedidos..."));
                }

                final pedidos = snapshot.data!;

                return ListView(
                  children: pedidos.entries.map((entry) {
                    return ListTile(
                      leading: Icon(Icons.receipt_long, color: Colors.green),
                      title: Text(entry.key),
                      trailing: Text(
                        "x${entry.value}",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}