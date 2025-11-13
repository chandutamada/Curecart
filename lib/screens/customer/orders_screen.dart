import 'package:flutter/material.dart';
import '../../models/order_model.dart';

class CustomerOrdersScreen extends StatefulWidget {
  const CustomerOrdersScreen({super.key});

  @override
  State<CustomerOrdersScreen> createState() => _CustomerOrdersScreenState();
}

class _CustomerOrdersScreenState extends State<CustomerOrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Sample orders - in a real app, this would come from a state management solution or API
  final List<Order> _orders = [
    Order(
      id: 'ORD001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      items: [
        OrderItem(
          id: 'oi1',
          medicineId: '1',
          medicineName: 'Paracetamol',
          price: 50.0,
          quantity: 2,
          total: 100.0,
        ),
        OrderItem(
          medicineId: '2',
          medicineName: 'Vitamin C',
          price: 120.0,
          quantity: 1,
          total: 120.0,
        ),
      ],
      subtotal: 220.0,
      tax: 11.0,
      deliveryFee: 40.0,
      total: 271.0,
      status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 5)).toIso8601String(),
      deliveryAddress: '123 Main St, City',
      paymentMethod: 'Credit Card',
    ),
    Order(
      id: 'ORD002',
      customerId: 'CUST001',
      customerName: 'John Doe',
      items: [
        OrderItem(
          id: 'oi2',
          medicineId: '3',
          medicineName: 'First Aid Kit',
          price: 350.0,
          quantity: 1,
          total: 350.0,
        ),
      ],
      subtotal: 350.0,
      tax: 17.5,
      deliveryFee: 40.0,
      total: 407.5,
      status: OrderStatus.shipped,
          createdAt: DateTime.now().subtract(const Duration(days: 2)).toIso8601String(),
      deliveryAddress: '123 Main St, City',
      paymentMethod: 'UPI',
    ),
    Order(
      id: 'ORD003',
      customerId: 'CUST001',
      customerName: 'John Doe',
      items: [
        OrderItem(
          id: 'oi3',
          medicineId: '4',
          medicineName: 'Antibiotics',
          price: 200.0,
          quantity: 1,
          total: 200.0,
        ),
      ],
      subtotal: 200.0,
      tax: 10.0,
      deliveryFee: 40.0,
      total: 250.0,
      status: OrderStatus.awaitingDoctorReview,
          createdAt: DateTime.now().subtract(const Duration(hours: 5)).toIso8601String(),
      deliveryAddress: '123 Main St, City',
      paymentMethod: 'Cash on Delivery',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
          child: SafeArea(
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF1E8C4E),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFF1E8C4E),
              tabs: const [
                Tab(text: 'Active'),
                Tab(text: 'Completed'),
                Tab(text: 'Cancelled'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList(_getActiveOrders()),
          _buildOrderList(_getCompletedOrders()),
          _buildOrderList(_getCancelledOrders()),
        ],
      ),
    );
  }

  List<Order> _getActiveOrders() {
    return _orders.where((order) => 
      order.status != OrderStatus.delivered && 
      order.status != OrderStatus.cancelled
    ).toList();
  }

  List<Order> _getCompletedOrders() {
    return _orders.where((order) => 
      order.status == OrderStatus.delivered
    ).toList();
  }

  List<Order> _getCancelledOrders() {
    return _orders.where((order) => 
      order.status == OrderStatus.cancelled
    ).toList();
  }

  Widget _buildOrderList(List<Order> orders) {
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.receipt_long_outlined,
              size: 80,
              color: Color(0xFFCCCCCC),
            ),
            const SizedBox(height: 16),
            const Text(
              'No orders found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return _buildOrderCard(orders[index]);
      },
    );
  }

  Widget _buildOrderCard(Order order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(51), // 0.2 opacity converted to alpha
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Order header
          Padding(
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
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    _buildStatusChip(order.status),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Ordered on ${_formatDate(DateTime.parse(order.createdAt))}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1),
              ],
            ),
          ),
          // Order items
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...List.generate(
                  order.items.length > 2 ? 2 : order.items.length,
                  (index) => _buildOrderItemRow(order.items[index]),
                ),
                if (order.items.length > 2)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 16.0),
                    child: Text(
                      '+ ${order.items.length - 2} more items',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                const Divider(height: 1),
              ],
            ),
          ),
          // Order footer
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Amount',
                      style: TextStyle(fontSize: 14),
                    ),
                    Text(
                      '₹${order.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E8C4E),
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    // Show order details (for now just show a message)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Order #${order.id} details coming soon!'),
                        backgroundColor: const Color(0xFF1E8C4E),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1E8C4E),
                    side: const BorderSide(color: Color(0xFF1E8C4E)),
                  ),
                  child: const Text('View Details'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItemRow(OrderItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(
                Icons.medication_outlined,
                size: 24,
                color: Color(0xFF1E8C4E),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.medicineName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${item.quantity} x ₹${item.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '₹${item.total.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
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
      case OrderStatus.pending:
        chipColor = Colors.blue;
        statusText = 'Pending';
        break;
      case OrderStatus.awaitingDoctorReview:
        chipColor = Colors.orange;
        statusText = 'Doctor Review';
        break;
      case OrderStatus.doctorApproved:
        chipColor = Colors.green;
        statusText = 'Approved';
        break;
      case OrderStatus.doctorRejected:
        chipColor = Colors.red;
        statusText = 'Rejected';
        break;
      case OrderStatus.awaitingVendorConfirmation:
        chipColor = Colors.purple;
        statusText = 'Vendor Confirmation';
        break;
      case OrderStatus.processing:
        chipColor = Colors.amber;
        statusText = 'Processing';
        break;
      case OrderStatus.shipped:
        chipColor = Colors.indigo;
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
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: chipColor),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          fontSize: 12,
          color: chipColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}