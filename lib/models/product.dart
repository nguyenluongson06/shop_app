class Product {
  int? id;
  String name;
  String description;
  double price;
  double rating;

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      price: map['price'],
      rating: map['rating'],
    );
  }
}
