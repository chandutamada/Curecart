import 'package:flutter/material.dart';
import '../../models/order_model.dart';

class NewOrdersScreen extends StatefulWidget {
  const NewOrdersScreen({super.key});

  @override
  State<NewOrdersScreen> createState() => _NewOrdersScreenState();
}

class _NewOrdersScreenState extends State<NewOrdersScreen> {
  // Sample data - in a real app, this would come from an API or database
  final List<Order> _newOrders = [
    Order(
      id: '1001',
      customerId: 'cust123',
      customerName: 'John Doe',
      items: [
        OrderItem(
          id: 'oi1',
          medicineId: 'med101',
          medicineName: 'Paracetamol 500mg',
          price: 5.99,
          quantity: 2,
          total: 11.98,
        ),
        OrderItem(
          medicineId: 'med102',
          medicineName: 'Amoxicillin 250mg',
          price: 12.50,
          quantity: 1,
          total: 12.50,
        ),
      ],
      subtotal: 24.48,
      tax: 2.45,
      deliveryFee: 3.99,
      total: 30.92,
      status: OrderStatus.awaitingVendorConfirmation,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
      deliveryAddress: '123 Main St, Anytown, AT 12345',
      paymentMethod: 'Credit Card',
    ),
    Order(
      id: '1002',
      customerId: 'cust456',
      customerName: 'Jane Smith',
      doctorId: 'doc789',
      doctorName: 'Dr. Robert Johnson',
      items: [
        OrderItem(
          id: 'oi2',
          medicineId: 'med201',
          medicineName: 'Insulin 100IU/ml',
          price: 45.99,
          quantity: 1,
          total: 45.99,
        ),
      ],
      subtotal: 45.99,
      tax: 4.60,
      deliveryFee: 3.99,
      total: 54.58,
      status: OrderStatus.doctorApproved,
      doctorReview: 'Approved for patient with diabetes.',
      doctorRecommendation: 'Take as prescribed.',
          createdAt: DateTime.now().subtract(const Duration(hours: 5)).toIso8601String(),
      deliveryAddress: '456 Oak Ave, Somewhere, SW 67890',
      paymentMethod: 'PayPal',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _newOrders.isEmpty
          ? const Center(child: Text('No new orders'))
          : ListView.builder(
              itemCount: _newOrders.length,
              itemBuilder: (context, index) {
                final order = _newOrders[index];
                return _buildOrderCard(order);
              },
            ),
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
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _acceptOrder(order),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E8C4E),
                  ),
                  child: const Text('Accept'),
                ),
                OutlinedButton(
                  onPressed: () => _rejectOrder(order),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                  child: const Text('Reject'),
                ),
              ],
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
      case OrderStatus.awaitingVendorConfirmation:
        chipColor = Colors.orange;
        statusText = 'Awaiting Confirmation';
        break;
      case OrderStatus.doctorApproved:
        chipColor = Colors.green;
        statusText = 'Doctor Approved';
        break;
      default:
        chipColor = Colors.blue;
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

  void _acceptOrder(Order order) {
    // In a real app, this would update the order status in the database
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order #${order.id} accepted')),
    );
    
    // Remove from new orders list
    setState(() {
      _newOrders.remove(order);
    });
  }

  void _rejectOrder(Order order) {
    // In a real app, this would update the order status in the database
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order #${order.id} rejected')),
    );
    
    // Remove from new orders list
    setState(() {
      _newOrders.remove(order);
    });
  }
}