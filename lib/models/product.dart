class Product {
  final String name;
  final int price;
  final String image;

  Product({required this.name, required this.price, required this.image});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          price == other.price &&
          image == other.image;

  @override
  int get hashCode => name.hashCode ^ price.hashCode ^ image.hashCode;
}

class ProductData {
  static Map<String, List<Product>> items = {
    "Baju": [
      Product(
        name: "Baju 1",
        price: 120000,
        image: "assets/images/baju_1.jpeg",
      ),
      Product(
        name: "Baju 2",
        price: 125000,
        image: "assets/images/baju_2.jpeg",
      ),
      Product(
        name: "Baju 3",
        price: 110000,
        image: "assets/images/baju_3.jpeg",
      ),
      Product(
        name: "Baju 4",
        price: 130000,
        image: "assets/images/baju_4.jpeg",
      ),
      Product(
        name: "Baju 5",
        price: 100000,
        image: "assets/images/baju_5.jpeg",
      ),
      Product(
        name: "Baju 6",
        price: 140000,
        image: "assets/images/baju_6.jpeg",
      ),
    ],
    "Celana": [
      Product(
        name: "Celana 1",
        price: 150000,
        image: "assets/images/celana_1.jpeg",
      ),
      Product(
        name: "Celana 2",
        price: 155000,
        image: "assets/images/celana_2.jpeg",
      ),
      Product(
        name: "Celana 3",
        price: 160000,
        image: "assets/images/celana_3.jpeg",
      ),
      Product(
        name: "Celana 4",
        price: 145000,
        image: "assets/images/celana_4.jpeg",
      ),
      Product(
        name: "Celana 5",
        price: 170000,
        image: "assets/images/celana_5.jpeg",
      ),
      Product(
        name: "Celana 6",
        price: 165000,
        image: "assets/images/celana_6.jpeg",
      ),
    ],
    "Sepatu": [
      Product(
        name: "Sepatu 1",
        price: 250000,
        image: "assets/images/sepatu_1.jpeg",
      ),
      Product(
        name: "Sepatu 2",
        price: 240000,
        image: "assets/images/sepatu_2.jpeg",
      ),
      Product(
        name: "Sepatu 3",
        price: 260000,
        image: "assets/images/sepatu_3.jpeg",
      ),
      Product(
        name: "Sepatu 4",
        price: 255000,
        image: "assets/images/sepatu_4.jpeg",
      ),
      Product(
        name: "Sepatu 5",
        price: 245000,
        image: "assets/images/sepatu_5.jpeg",
      ),
      Product(
        name: "Sepatu 6",
        price: 270000,
        image: "assets/images/sepatu_6.jpeg",
      ),
    ],
    "Rok": [
      Product(name: "Rok 1", price: 100000, image: "assets/images/rok_1.jpeg"),
      Product(name: "Rok 2", price: 125000, image: "assets/images/rok_2.jpeg"),
      Product(name: "Rok 3", price: 110000, image: "assets/images/rok_3.jpeg"),
      Product(name: "Rok 4", price: 130000, image: "assets/images/rok_4.jpeg"),
      Product(name: "Rok 5", price: 115000, image: "assets/images/rok_5.jpeg"),
      Product(name: "Rok 6", price: 120000, image: "assets/images/rok_6.jpeg"),
    ],
    "Hijab": [
      Product(
        name: "Hijab 1",
        price: 45000,
        image: "assets/images/hijab_1.jpeg",
      ),
      Product(
        name: "Hijab 2",
        price: 50000,
        image: "assets/images/hijab_2.jpeg",
      ),
      Product(
        name: "Hijab 3",
        price: 42000,
        image: "assets/images/hijab_3.jpeg",
      ),
      Product(
        name: "Hijab 4",
        price: 48000,
        image: "assets/images/hijab_4.jpeg",
      ),
      Product(
        name: "Hijab 5",
        price: 47000,
        image: "assets/images/hijab_5.jpeg",
      ),
      Product(
        name: "Hijab 6",
        price: 52000,
        image: "assets/images/hijab_6.jpeg",
      ),
    ],
    "Jacket": [
      Product(
        name: "Jacket 1",
        price: 220000,
        image: "assets/images/jaket_1.jpeg",
      ),
      Product(
        name: "Jacket 2",
        price: 250000,
        image: "assets/images/jaket_2.jpeg",
      ),
    ],
    "Hoodie": [
      Product(
        name: "Hoodie 1",
        price: 160000,
        image: "assets/images/hoodie_1.jpeg",
      ),
      Product(
        name: "Hoodie 2",
        price: 170000,
        image: "assets/images/hoodie_2.jpeg",
      ),
      Product(
        name: "Hoodie 3",
        price: 150000,
        image: "assets/images/hoodie_3.jpeg",
      ),
      Product(
        name: "Hoodie 4",
        price: 165000,
        image: "assets/images/hoodie_4.jpeg",
      ),
    ],
  };

  static List<Product> getAllItems() {
    return items.values.expand((list) => list).toList();
  }
}
