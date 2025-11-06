class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image; // local asset path
  final String category;
  final double rating;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.rating,
    required this.stock,
  });

  @override
  String toString() {
    return 'Product(id: $id, name: $name)';
  }
}
