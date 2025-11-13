import 'package:flutter/material.dart';
import '../../models/order_model.dart';

class CompletedReviewsScreen extends StatefulWidget {
  const CompletedReviewsScreen({super.key});

  @override
  State<CompletedReviewsScreen> createState() => _CompletedReviewsScreenState();
}

class _CompletedReviewsScreenState extends State<CompletedReviewsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Sample completed orders - in a real app, this would come from a state management solution or API
  final List<Order> _completedOrders = [
    Order(
      id: 'ORD001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      doctorId: 'DOC001',
      doctorName: 'Dr. Smith',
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
      status: OrderStatus.doctorApproved,
      doctorReview: 'Patient has mild fever and cold symptoms.',
      doctorRecommendation: 'Take Paracetamol every 6 hours and Vitamin C daily.',
          createdAt: DateTime.now().subtract(const Duration(days: 5)).toIso8601String(),
          updatedAt: DateTime.now().subtract(const Duration(days: 4)).toIso8601String(),
      deliveryAddress: '123 Main St, City',
      paymentMethod: 'Credit Card',
    ),
    Order(
      id: 'ORD002',
      customerId: 'CUST002',
      customerName: 'Jane Smith',
      doctorId: 'DOC001',
      doctorName: 'Dr. Smith',
      items: [
        OrderItem(
          id: 'oi2',
          medicineId: '3',
          medicineName: 'Antibiotics',
          price: 350.0,
          quantity: 1,
          total: 350.0,
        ),
      ],
      subtotal: 350.0,
      tax: 17.5,
      deliveryFee: 40.0,
      total: 407.5,
      status: OrderStatus.doctorRejected,
      doctorReview: 'Patient requires in-person consultation before antibiotics can be prescribed.',
      doctorRecommendation: 'Please visit a clinic for proper diagnosis.',
          createdAt: DateTime.now().subtract(const Duration(days: 3)).toIso8601String(),
          updatedAt: DateTime.now().subtract(const Duration(days: 2)).toIso8601String(),
      deliveryAddress: '456 Oak St, City',
      paymentMethod: 'UPI',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
                Tab(text: 'Approved'),
                Tab(text: 'Rejected'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList(_getApprovedOrders()),
          _buildOrderList(_getRejectedOrders()),
        ],
      ),
    );
  }

  List<Order> _getApprovedOrders() {
    return _completedOrders.where((order) => 
      order.status == OrderStatus.doctorApproved
    ).toList();
  }

  List<Order> _getRejectedOrders() {
    return _completedOrders.where((order) => 
      order.status == OrderStatus.doctorRejected
    ).toList();
  }

  Widget _buildOrderList(List<Order> orders) {
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.history_outlined,
              size: 80,
              color: Color(0xFFCCCCCC),
            ),
            const SizedBox(height: 16),
            const Text(
              'No reviews found',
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
    final bool isApproved = order.status == OrderStatus.doctorApproved;
    final Color statusColor = isApproved ? const Color(0xFF1E8C4E) : Colors.red;
    final String statusText = isApproved ? 'Approved' : 'Rejected';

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
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: statusColor),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 12,
                          color: statusColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Patient: ${order.customerName}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Reviewed on ${_formatDate(DateTime.parse((order.updatedAt ?? order.createdAt)))}',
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
                const Text(
                  'Prescription Items:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                ...List.generate(
                  order.items.length,
                  (index) => _buildOrderItemRow(order.items[index]),
                ),
                const SizedBox(height: 16),
                if (order.doctorReview != null) ...[                  
                  const Text(
                    'Your Review:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Text(
                      order.doctorReview!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                if (order.doctorRecommendation != null) ...[                  
                  const Text(
                    'Your Recommendation:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Text(
                      order.doctorRecommendation!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                const Divider(height: 1),
              ],
            ),
          ),
          // View details button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // TODO: Navigate to detailed view
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF1E8C4E),
                  side: const BorderSide(color: Color(0xFF1E8C4E)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('View Full Details'),
              ),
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}