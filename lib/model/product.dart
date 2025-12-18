class Product {
  int id;
  String title;
  dynamic price;
  String description;
  String category;
  String image;
  Product({required this.id,
           required this.title,
           required this.price,
           required this.description,
           required this.category,
           required this.image
    });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: json['price'] ?? 0,
      description: json['description' ] ?? 0,
      category: json['category' ] ?? 0,
      image: json['image'] ?? '',
    );

  }  
}