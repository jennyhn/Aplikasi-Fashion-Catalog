import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../models/product.dart';
import '../widgets/product_tile.dart';
import 'favorite_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> categories = [
    "Semua",
    "Baju",
    "Celana",
    "Sepatu",
    "Rok",
    "Hijab",
    "Jacket",
    "Hoodie",
  ];

  @override
  Widget build(BuildContext context) {
    final selectedCategory = categories[selectedIndex];

    final List<Product> items = selectedCategory == "Semua"
        ? ProductData.getAllItems()
        : ProductData.items[selectedCategory]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F4F4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Fashion Catalog",
          style: TextStyle(
            color: Colors.brown.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            color: Colors.brown.shade800,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritePage()),
              );
            },
          ),
        ],
      ),
      body: Row(
        children: [
          // SIDEBAR CATEGORY
          Container(
            width: 95,
            margin: const EdgeInsets.only(left: 12),
            child: ListView.builder(
              itemCount: categories.length,
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              itemBuilder: (_, i) {
                final bool active = selectedIndex == i;
                return GestureDetector(
                  onTap: () => setState(() => selectedIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 10,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? const Color.fromARGB(255, 89, 0, 0)
                          : const Color(0xFFF1E5E5),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: active
                          ? [
                              BoxShadow(
                                color: Colors.red.shade200.withOpacity(0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Text(
                      categories[i],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: active ? Colors.white : Colors.brown.shade700,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // GRID PRODUK
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 16, left: 8),
              child: MasonryGridView.count(
                crossAxisCount: 2,
                itemCount: items.length,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                itemBuilder: (_, i) => ProductTile(product: items[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
