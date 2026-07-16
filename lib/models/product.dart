class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  // JSON (Map) verisinden bir Product nesnesi oluşturur.
  // Örn: assets/data/products.json içindeki her bir kaydı Product'a çevirmek için kullanılır.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
    );
  }

  // Product nesnesini tekrar JSON (Map) formatına çevirir.
  // Örn: sepeti veya favorileri ileride kaydetmek istersek işe yarar.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}