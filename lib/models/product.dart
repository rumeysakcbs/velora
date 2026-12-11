class Product {
  final String id;
  final String name;
  final String description;
  final String category;
  final double price;
  final String image;
  final List<String> sizes;
  final List<String> colors;
  final int stock;
  final bool isFeatured;
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.image,
    required this.sizes,
    required this.colors,
    required this.stock,
    this.isFeatured = false,
    this.isNew = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
      sizes: List<String>.from(json['sizes'] as List),
      colors: List<String>.from(json['colors'] as List),
      stock: json['stock'] as int,
      isFeatured: json['isFeatured'] as bool? ?? false,
      isNew: json['isNew'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'price': price,
      'image': image,
      'sizes': sizes,
      'colors': colors,
      'stock': stock,
      'isFeatured': isFeatured,
      'isNew': isNew,
    };
  }

  bool get isInStock => stock > 0;
}
