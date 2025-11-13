class Medicine {
  final String id;
  final String name;
  final String? description;
  final double price;
  final String category;
  final String vendorId;
  final String vendorName;
  final int stockQuantity;
  final String? imageUrl;
  final bool requiresPrescription;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;

  Medicine({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.category,
    required this.vendorId,
    required this.vendorName,
    required this.stockQuantity,
    this.imageUrl,
    required this.requiresPrescription,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      vendorId: json['vendor_id'],
      vendorName: json['vendor_name'],
      stockQuantity: json['stock_quantity'],
      imageUrl: json['image_url'],
      requiresPrescription: json['requires_prescription'] ?? false,
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'vendor_id': vendorId,
      'vendor_name': vendorName,
      'stock_quantity': stockQuantity,
      'image_url': imageUrl,
      'requires_prescription': requiresPrescription,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}