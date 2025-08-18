class Medicine {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String vendorId;
  final String vendorName;
  final int stockQuantity;
  final String? imageUrl;
  final bool requiresPrescription;

  Medicine({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.vendorId,
    required this.vendorName,
    required this.stockQuantity,
    this.imageUrl,
    required this.requiresPrescription,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      category: json['category'],
      vendorId: json['vendorId'],
      vendorName: json['vendorName'],
      stockQuantity: json['stockQuantity'],
      imageUrl: json['imageUrl'],
      requiresPrescription: json['requiresPrescription'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'vendorId': vendorId,
      'vendorName': vendorName,
      'stockQuantity': stockQuantity,
      'imageUrl': imageUrl,
      'requiresPrescription': requiresPrescription,
    };
  }
}