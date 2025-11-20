import 'package:flutter/material.dart';
import '../widgets/product_tile.dart';
import '../favorites.dart';
import '../models/product.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite"),
        backgroundColor: Colors.brown.shade700,
        centerTitle: true,
      ),
      body: ValueListenableBuilder<Set<Product>>(
        valueListenable: favoriteProducts,
        builder: (context, favorites, _) {
          if (favorites.isEmpty) {
            return const Center(child: Text("Belum ada favorit"));
          }

          final items = favorites.toList();

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (_, i) => ProductTile(product: items[i]),
          );
        },
      ),
    );
  }
}
