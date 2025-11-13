import 'package:flutter/material.dart';
import '../../models/order_model.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Sample data - in a real app, this would come from an API or database
  final List<Order> _processingOrders = [
    Order(
      id: '1003',
      customerId: 'cust789',
      customerName: 'Michael Brown',
      items: [
        OrderItem(
          id: 'oi1',
          medicineId: 'med301',
          medicineName: 'Vitamin D3 1000IU',
          price: 8.99,
          quantity: 3,
          total: 26.97,
        ),
      ],
      subtotal: 26.97,
      tax: 2.70,
      deliveryFee: 3.99,
      total: 33.66,
      status: OrderStatus.processing,
          createdAt: DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
      deliveryAddress: '789 Pine St, Somewhere, SW 67890',
      paymentMethod: 'Credit Card',
    ),
  ];

  final List<Order> _shippedOrders = [
    Order(
      id: '1004',
      customerId: 'cust101',
      customerName: 'Emily Wilson',
      items: [
        OrderItem(
          id: 'oi2',
          medicineId: 'med102',
          medicineName: 'Amoxicillin 250mg',
          price: 12.50,
          quantity: 1,
          total: 12.50,
        ),
        OrderItem(
          medicineId: 'med101',
          medicineName: 'Paracetamol 500mg',
          price: 5.99,
          quantity: 2,
          total: 11.98,
        ),
      ],
      subtotal: 24.48,
      tax: 2.45,
      deliveryFee: 3.99,
      total: 30.92,
      status: OrderStatus.shipped,
          createdAt: DateTime.now().subtract(const Duration(days: 2)).toIso8601String(),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
      deliveryAddress: '101 Elm St, Anytown, AT 12345',
      paymentMethod: 'Debit Card',
    ),
  ];

  final List<Order> _deliveredOrders = [
    Order(
      id: '1005',
      customerId: 'cust202',
      customerName: 'David Johnson',
      doctorId: 'doc303',
      doctorName: 'Dr. Sarah Lee',
      items: [
        OrderItem(
          id: 'oi3',
          medicineId: 'med201',
          medicineName: 'Insulin 100IU/ml',
          price: 45.99,
          quantity: 2,
          total: 91.98,
        ),
      ],
      subtotal: 91.98,
      tax: 9.20,
      deliveryFee: 0.00, // Free delivery
      total: 101.18,
      status: OrderStatus.delivered,
      doctorReview: 'Approved for patient with type 1 diabetes.',
      doctorRecommendation: 'Take as prescribed by physician.',
          createdAt: DateTime.now().subtract(const Duration(days: 7)).toIso8601String(),
          updatedAt: DateTime.now().subtract(const Duration(days: 5)).toIso8601String(),
      deliveryAddress: '202 Maple Ave, Somewhere, SW 67890',
      paymentMethod: 'Credit Card',
    ),
  ];

  final List<Order> _cancelledOrders = [
    Order(
      id: '1006',
      customerId: 'cust303',
      customerName: 'Lisa Thompson',
      items: [
        OrderItem(
          id: 'oi4',
          medicineId: 'med301',
          medicineName: 'Vitamin D3 1000IU',
          price: 8.99,
          quantity: 1,
          total: 8.99,
        ),
      ],
      subtotal: 8.99,
      tax: 0.90,
      deliveryFee: 3.99,
      total: 13.88,
      status: OrderStatus.cancelled,
          createdAt: DateTime.now().subtract(const Duration(days: 10)).toIso8601String(),
          updatedAt: DateTime.now().subtract(const Duration(days: 9)).toIso8601String(),
      deliveryAddress: '303 Oak St, Anytown, AT 12345',
      paymentMethod: 'PayPal',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            labelColor: const Color(0xFF1E8C4E),
            unselectedLabelColor: Colors.grey,
            indicatorColor: const Color(0xFF1E8C4E),
            tabs: const [
              Tab(text: 'Processing'),
              Tab(text: 'Shipped'),
              Tab(text: 'Delivered'),
              Tab(text: 'Cancelled'),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList(_processingOrders),
          _buildOrderList(_shippedOrders),
          _buildOrderList(_deliveredOrders),
          _buildOrderList(_cancelledOrders),
        ],
      ),
    );
  }

  Widget _buildOrderList(List<Order> orders) {
    return orders.isEmpty
        ? const Center(child: Text('No orders'))
        : ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return _buildOrderCard(order);
            },
          );
  }

  Widget _buildOrderCard(Order order) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      elevation: 2.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${order.id}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                _buildStatusChip(order.status),
              ],
            ),
            const SizedBox(height: 8),
            Text('Customer: ${order.customerName}'),
            Text('Date: ${_formatDate(DateTime.parse(order.createdAt))}'),
            if (order.updatedAt != null)
              Text('Updated: ${_formatDate(DateTime.parse(order.updatedAt!))}'),
            if (order.doctorName != null)
              Text('Doctor: ${order.doctorName}'),
            const Divider(),
            const Text(
              'Items:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            ...order.items.map((item) => _buildOrderItemRow(item)),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '₹${order.total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E8C4E),
                  ),
                ),
              ],
            ),
            if (order.status == OrderStatus.processing)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _markAsShipped(order),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E8C4E),
                      ),
                      icon: const Icon(Icons.local_shipping),
                      label: const Text('Mark as Shipped'),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItemRow(OrderItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 3,
            child: Text(item.medicineName),
          ),
          Expanded(
            flex: 1,
            child: Text('${item.quantity}x'),
          ),
          Expanded(
            flex: 1,
            child: Text('₹${item.price.toStringAsFixed(2)}'),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '₹${item.total.toStringAsFixed(2)}',
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(OrderStatus status) {
    Color chipColor;
    String statusText;

    switch (status) {
      case OrderStatus.processing:
        chipColor = Colors.blue;
        statusText = 'Processing';
        break;
      case OrderStatus.shipped:
        chipColor = Colors.orange;
        statusText = 'Shipped';
        break;
      case OrderStatus.delivered:
        chipColor = Colors.green;
        statusText = 'Delivered';
        break;
      case OrderStatus.cancelled:
        chipColor = Colors.red;
        statusText = 'Cancelled';
        break;
      default:
        chipColor = Colors.grey;
        statusText = status.toString().split('.').last;
    }

    return Chip(
      label: Text(
        statusText,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: chipColor,
      padding: const EdgeInsets.all(0),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _markAsShipped(Order order) {
    // In a real app, this would update the order status in the database
    setState(() {
      _processingOrders.remove(order);
      final updatedOrder = Order(
        id: order.id,
        customerId: order.customerId,
        customerName: order.customerName,
        doctorId: order.doctorId,
        doctorName: order.doctorName,
        vendorId: order.vendorId,
        vendorName: order.vendorName,
        items: order.items,
        subtotal: order.subtotal,
        tax: order.tax,
        deliveryFee: order.deliveryFee,
        total: order.total,
        status: OrderStatus.shipped,
        doctorReview: order.doctorReview,
        doctorRecommendation: order.doctorRecommendation,
        createdAt: order.createdAt,
        updatedAt: DateTime.now(),
        deliveryAddress: order.deliveryAddress,
        paymentMethod: order.paymentMethod,
      );
      _shippedOrders.add(updatedOrder);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order #${order.id} marked as shipped')),
    );
  }
}