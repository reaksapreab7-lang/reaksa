class Coffee {
  final String name;
  final String imageUrl;
  final double price;
  final double rating;
  final String description;
  final List<String> chocolateOptions;
  final String category;
  bool isFavorite;

  Coffee({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.description,
    required this.chocolateOptions,
    required this.category,
    this.isFavorite = false,
  });
}

class CartItem {
  final Coffee coffee;
  int quantity;
  final String chocolateType;
  final String size;

  CartItem({
    required this.coffee,
    required this.quantity,
    required this.chocolateType,
    this.size = 'មធ្យម',
  });
}
