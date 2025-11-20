import 'package:flutter/material.dart';
import '../models/product.dart';
import '../favorites.dart';

class ProductTile extends StatefulWidget {
  final Product product;

  const ProductTile({super.key, required this.product});

  @override
  State<ProductTile> createState() => _ProductTileState();
}

class _ProductTileState extends State<ProductTile> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = favoriteProducts.value.contains(widget.product);
  }

  void toggleFavorite() {
    setState(() => isFavorite = !isFavorite);

    if (isFavorite) {
      favoriteProducts.value = {...favoriteProducts.value, widget.product};
    } else {
      favoriteProducts.value = {...favoriteProducts.value}
        ..remove(widget.product);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double dynamicHeight = 180 + (widget.product.name.hashCode % 80);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        children: [
          SizedBox(
            height: dynamicHeight,
            child: Image.asset(widget.product.image, fit: BoxFit.cover),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.0),
                    Colors.black.withOpacity(0.6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Rp ${widget.product.price}",
                    style: const TextStyle(
                      color: Color(0xFFE8C6C6),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Tombol favorite
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: toggleFavorite,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.black26,
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
