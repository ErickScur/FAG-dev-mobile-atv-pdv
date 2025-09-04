import 'package:flutter/material.dart';
import 'package:pdv/models/product.dart';
import 'package:pdv/widgets/drawer.dart';
import 'package:pdv/screens/product_detail.dart';
import 'package:pdv/screens/cart.dart';
import 'package:pdv/globals.dart' as globals;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: const Text('Produtos'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder<Map<String, Product>>(
              valueListenable: globals.products,
              builder: (context, map, _) {
                if (map.isEmpty) {
                  return const Center(child: Text('Sem produtos ainda'));
                }
                final products = map.entries.toList();

                return GridView.count(
                  padding: const EdgeInsets.all(16),
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    for (final entry in products)
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailScreen(product: entry.value),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Card(
                              elevation: 2,
                              child: Image(
                                image: NetworkImage(entry.value.imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(entry.value.name),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
                child: const Text(
                  "Finalizar",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
          ),
        ],
      ),
      drawer: const Drawer(child: CustomDrawer()),
    );
  }
}
