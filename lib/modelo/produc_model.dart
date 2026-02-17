class ProductModel {
  final int id;
  final String title;
  final double price;
  final String image;
  final int stock;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.stock,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      title: json["title"],
      price: (json["price"] as num).toDouble(),
      image: json["thumbnail"],
      stock: json["stock"],
    );
  }
}
