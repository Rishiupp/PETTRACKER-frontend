// import 'package:flutter/material.dart';
// import '../../../core/constants/colors.dart';
// import '../../../data/models/payment_model.dart';

// class OrdersScreen extends StatefulWidget {
//   const OrdersScreen({Key? key}) : super(key: key);

//   @override
//   State<OrdersScreen> createState() => _OrdersScreenState();
// }

// class _OrdersScreenState extends State<OrdersScreen> {
//   List<PaymentModel> _orders = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadOrders();
//   }

//   void _loadOrders() async {
//     // Simulate loading orders
//     await Future.delayed(const Duration(seconds: 1));
    
//     setState(() {
//       _orders = [
//         PaymentModel(
//           id: '1',
//           amount: 29.99,
//           currency: 'USD',
//           status: 'completed',
//           paymentMethod: 'credit_card',
//           description: 'Pet Registration - Max (Golden Retriever)',
//           createdAt: DateTime.now().subtract(const Duration(days: 5)),
//           updatedAt: DateTime.now().subtract(const Duration(days: 5)),
//           transactionId: 'txn_123456789',
//           metadata: {'petId': '123', 'registrationType': 'premium'},
//         ),
//         PaymentModel(
//           id: '2',
//           amount: 9.99,
//           currency: 'USD',
//           status: 'pending',
//           paymentMethod: 'paypal',
//           description: 'QR Code Generation - Luna (Cat)',
//           createdAt: DateTime.now().subtract(const Duration(hours: 2)),
//           updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
//           transactionId: 'txn_987654321',
//           metadata: {'qrCodeId': '456'},
//         ),
//         PaymentModel(
//           id: '3',
//           amount: 19.99,
//           currency: 'USD',
//           status: 'completed',
//           paymentMethod: 'credit_card',
//           description: 'Pet Registration - Buddy (Labrador)',
//           createdAt: DateTime.now().subtract(const Duration(days: 15)),
//           updatedAt: DateTime.now().subtract(const Duration(days: 15)),
//           transactionId: 'txn_456789123',
//           metadata: {'petId': '789', 'registrationType': 'basic'},
//         ),
//       ];
//       _isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: const Text('Order History'),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _orders.isEmpty
//               ? _buildEmptyState()
//               : RefreshIndicator(
//                   onRefresh: () async {
//                     _loadOrders();
//                   },
//                   child: ListView.builder(
//                     padding: const EdgeInsets.all(16),
//                     itemCount: _orders.length,
//                     itemBuilder: (context, index) {
//                       final order = _orders[index];
//                       return _buildOrderCard(order);
//                     },
//                   ),
//                 ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             width: 120,
//             height: 120,
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(60),
//             ),
//             child: Icon(
//               Icons.receipt_long,
//               size: 60,
//               color: Colors.grey[400],
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'No Orders Yet',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[600],
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             'Your order history will appear here\nwhen you make purchases.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey[500],
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 32),
//           ElevatedButton.icon(
//             onPressed: () {
//               Navigator.pushNamed(context, '/pets/add');
//             },
//             icon: const Icon(Icons.add),
//             label: const Text('Register Your First Pet'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primary,
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildOrderCard(PaymentModel order) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Order Header
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: _getStatusColor(order.status).withOpacity(0.1),
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(12),
//                 topRight: Radius.circular(12),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: _getStatusColor(order.status),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     _getStatusIcon(order.status),
//                     color: Colors.white,
//                     size: 16,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         order.description,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Order #${order.id}',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       '\$${order.amount.toStringAsFixed(2)}',
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: _getStatusColor(order.status),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         order.status.toUpperCase(),
//                         style: const TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
          
//           // Order Details
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 _buildDetailRow('Date', _formatDate(order.createdAt)),
//                 _buildDetailRow('Payment Method', _formatPaymentMethod(order.paymentMethod)),
//                 _buildDetailRow('Transaction ID', order.transactionId),
//                 if (order.status == 'completed')
//                   _buildDetailRow('Completed', _formatDate(order.updatedAt)),
//               ],
//             ),
//           ),
          
//           // Action Buttons
//           if (order.status == 'pending')
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: const BoxDecoration(
//                 border: Border(
//                   top: BorderSide(color: Colors.grey, width: 0.5),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => _cancelOrder(order.id),
//                       style: OutlinedButton.styleFrom(
//                         foregroundColor: Colors.red,
//                         side: const BorderSide(color: Colors.red),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: const Text('Cancel Order'),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () => _retryPayment(order.id),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primary,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: const Text('Retry Payment'),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'failed':
//         return Colors.red;
//       case 'cancelled':
//         return Colors.grey;
//       default:
//         return AppColors.primary;
//     }
//   }

//   IconData _getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Icons.check_circle;
//       case 'pending':
//         return Icons.schedule;
//       case 'failed':
//         return Icons.error;
//       case 'cancelled':
//         return Icons.cancel;
//       default:
//         return Icons.receipt;
//     }
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
//   }

//   String _formatPaymentMethod(String method) {
//     switch (method.toLowerCase()) {
//       case 'credit_card':
//         return 'Credit Card';
//       case 'paypal':
//         return 'PayPal';
//       case 'apple_pay':
//         return 'Apple Pay';
//       default:
//         return method;
//     }
//   }

//   void _cancelOrder(String orderId) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Cancel Order'),
//         content: const Text('Are you sure you want to cancel this order? This action cannot be undone.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('No'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               // TODO: Implement cancel order
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('Order cancelled successfully'),
//                   backgroundColor: Colors.green,
//                 ),
//               );
//             },
//             child: const Text('Yes'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _retryPayment(String orderId) {
//     // TODO: Implement retry payment
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Redirecting to payment...'),
//         backgroundColor: AppColors.primary,
//       ),
//     );
//   }
// }
