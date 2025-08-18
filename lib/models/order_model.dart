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
  final DateTime createdAt;
  final DateTime? updatedAt;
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
      customerId: json['customerId'],
      customerName: json['customerName'],
      doctorId: json['doctorId'],
      doctorName: json['doctorName'],
      vendorId: json['vendorId'],
      vendorName: json['vendorName'],
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item))
          .toList(),
      subtotal: json['subtotal'].toDouble(),
      tax: json['tax'].toDouble(),
      deliveryFee: json['deliveryFee'].toDouble(),
      total: json['total'].toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString() == 'OrderStatus.${json['status']}',
        orElse: () => OrderStatus.pending,
      ),
      doctorReview: json['doctorReview'],
      doctorRecommendation: json['doctorRecommendation'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      deliveryAddress: json['deliveryAddress'],
      paymentMethod: json['paymentMethod'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'customerName': customerName,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'vendorId': vendorId,
      'vendorName': vendorName,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'deliveryFee': deliveryFee,
      'total': total,
      'status': status.toString().split('.').last,
      'doctorReview': doctorReview,
      'doctorRecommendation': doctorRecommendation,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
    };
  }
}

class OrderItem {
  final String medicineId;
  final String medicineName;
  final double price;
  final int quantity;
  final double total;

  OrderItem({
    required this.medicineId,
    required this.medicineName,
    required this.price,
    required this.quantity,
    required this.total,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      medicineId: json['medicineId'],
      medicineName: json['medicineName'],
      price: json['price'].toDouble(),
      quantity: json['quantity'],
      total: json['total'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'medicineId': medicineId,
      'medicineName': medicineName,
      'price': price,
      'quantity': quantity,
      'total': total,
    };
  }
}