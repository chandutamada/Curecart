import 'medicine_model.dart';

// Hybrid CartItem to support both backend shape and existing demo UI
class CartItem {
  // Backend fields (optional in UI demo mode)
  final String? id;
  final String? userId;
  final String? medicineId;
  final String? createdAt;
  final String? updatedAt;

  // UI/demo fields
  Medicine medicine;
  int quantity;

  CartItem({
    this.id,
    this.userId,
    this.medicineId,
    this.createdAt,
    this.updatedAt,
    required this.medicine,
    this.quantity = 1,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      userId: json['user_id'],
      medicineId: json['medicine_id'],
      quantity: json['quantity'] ?? 1,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      medicine: json['medicine'] != null
          ? Medicine.fromJson(json['medicine'])
          : Medicine(
              id: json['medicine_id'] ?? '',
              name: json['medicine_name'] ?? 'Medicine',
              description: json['description'],
              price: (json['price'] ?? 0).toDouble(),
              category: json['category'] ?? '-',
              vendorId: json['vendor_id'] ?? '-',
              vendorName: json['vendor_name'] ?? '-',
              stockQuantity: json['stock_quantity'] ?? 0,
              requiresPrescription: json['requires_prescription'] ?? false,
              isActive: true,
            ),
    );
  }
}
