class Product {
  final String id;
  final String name;
  final double defaultPrice;
  final String imageUrl;
  double? lastBoughtPrice;
  double? currentBoughtPrice;
  bool isBought;

  Product({
    required this.id,
    required this.name,
    required this.defaultPrice,
    required this.imageUrl,
    this.lastBoughtPrice,
    this.currentBoughtPrice,
    this.isBought = false,
  });

  // From API (external data)
  factory Product.fromApi(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['title'],
      defaultPrice: (json['price'] as num).toDouble(),
      imageUrl: json['thumbnail'] ?? '',
    );
  }

  // Convert to Firestore Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'defaultPrice': defaultPrice,
      'imageUrl': imageUrl,
      'lastBoughtPrice': lastBoughtPrice ?? 0.0,
      'currentBoughtPrice': currentBoughtPrice ?? 0.0,
      'isBought': isBought,
    };
  }

  // From Firestore document
  factory Product.fromFirestore(Map<String, dynamic> data) {
    return Product(
      id: data['id'],
      name: data['name'],
      defaultPrice: (data['defaultPrice'] as num).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      lastBoughtPrice: data['lastBoughtPrice'] != null
          ? (data['lastBoughtPrice'] as num).toDouble()
          : null,
      currentBoughtPrice: data['currentBoughtPrice'] != null
          ? (data['currentBoughtPrice'] as num).toDouble()
          : null,
      isBought: data['isBought'] ?? false,
    );
  }
}
