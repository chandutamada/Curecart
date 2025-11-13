enum OrderStatus {
  pending,
  awaitingDoctorReview,
  doctorApproved,
  doctorRejected,
  awaitingVendorConfirmation,
  processing,
  shipped,
  delivered,
  cancelled
}

class Order {
  final String id;
  final String customerId;
  final String customerName;
  final String? doctorId;
  final String? doctorName;
  final String? vendorId;
  final String? vendorName;
  final List<OrderItem> items;
  final double subtotal;
  final double tax;
  final double deliveryFee;
  final double total;
  final OrderStatus status;
  final String? doctorReview;
  final String? doctorRecommendation;
  final String createdAt;
  final String? updatedAt;
  final String? deliveryAddress;
  final String? paymentMethod;

  Order({
    required this.id,
    required this.customerId,
    required this.customerName,
    this.doctorId,
    this.doctorName,
    this.vendorId,
    this.vendorName,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.deliveryFee,
    required this.total,
    required this.status,
    this.doctorReview,
    this.doctorRecommendation,
    required this.createdAt,
    this.updatedAt,
    this.deliveryAddress,
    this.paymentMethod,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      customerId: json['customer_id'],
      customerName: json['customer_name'],
      doctorId: json['doctor_id'],
      doctorName: json['doctor_name'],
      vendorId: json['vendor_id'],
      vendorName: json['vendor_name'],
      items: (json['order_items'] as List? ?? [])
          .map((item) => OrderItem.fromJson(item))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      tax: (json['tax'] as num).toDouble(),
      deliveryFee: (json['delivery_fee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString() == 'OrderStatus.' + (json['status'] ?? 'pending'),
        orElse: () => OrderStatus.pending,
      ),
      doctorReview: json['doctor_review'],
      doctorRecommendation: json['doctor_recommendation'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'],
      deliveryAddress: json['delivery_address'],
      paymentMethod: json['payment_method'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer_id': customerId,
      'customer_name': customerName,
      'doctor_id': doctorId,
      'doctor_name': doctorName,
      'vendor_id': vendorId,
      'vendor_name': vendorName,
      'order_items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'delivery_fee': deliveryFee,
      'total': total,
      'status': status.toString().split('.').last,
      'doctor_review': doctorReview,
      'doctor_recommendation': doctorRecommendation,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'delivery_address': deliveryAddress,
      'payment_method': paymentMethod,
    };
  }
}

class OrderItem {
  final String id;
  final String medicineId;
  final String medicineName;
  final double price;
  final int quantity;
  final double total;
  final String createdAt;

  OrderItem({
    required this.id,
    required this.medicineId,
    required this.medicineName,
    required this.price,
    required this.quantity,
    required this.total,
    required this.createdAt,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? '',
      medicineId: json['medicine_id'],
      medicineName: json['medicine_name'],
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'],
      total: (json['total'] as num).toDouble(),
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medicine_id': medicineId,
      'medicine_name': medicineName,
      'price': price,
      'quantity': quantity,
      'total': total,
      'created_at': createdAt,
    };
  }
}