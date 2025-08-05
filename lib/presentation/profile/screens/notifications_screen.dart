// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../../core/constants/colors.dart';
// import '../../common/widgets/loading_widget.dart';
// import '../../common/widgets/error_widget.dart';
// import '../providers/profile_provider.dart';
// import '../widgets/notification_item.dart';
// import '../../../data/models/notification_model.dart';

// class NotificationsScreen extends StatefulWidget {
//   const NotificationsScreen({Key? key}) : super(key: key);

//   @override
//   State<NotificationsScreen> createState() => _NotificationsScreenState();
// }

// class _NotificationsScreenState extends State<NotificationsScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ProfileProvider>().loadNotifications();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: const Text('Notifications'),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           Consumer<ProfileProvider>(
//             builder: (context, profileProvider, child) {
//               if (profileProvider.notifications.isNotEmpty) {
//                 return TextButton(
//                   onPressed: () => _showClearAllDialog(context),
//                   child: const Text(
//                     'Clear All',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 );
//               }
//               return const SizedBox.shrink();
//             },
//           ),
//         ],
//       ),
//       body: Consumer<ProfileProvider>(
//         builder: (context, profileProvider, child) {
//           if (profileProvider.isLoading) {
//             return const LoadingWidget();
//           }

//           if (profileProvider.error != null) {
//             return CustomErrorWidget(
//               message: profileProvider.error!,
//               onRetry: () => profileProvider.loadNotifications(),
//             );
//           }

//           if (profileProvider.notifications.isEmpty) {
//             return _buildEmptyState();
//           }

//           return RefreshIndicator(
//             onRefresh: () async {
//               await profileProvider.loadNotifications();
//             },
//             child: ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: profileProvider.notifications.length,
//               itemBuilder: (context, index) {
//                 final notification = profileProvider.notifications[index];
//                 return NotificationItem(
//                   notification: notification,
//                   onTap: () => _handleNotificationTap(notification),
//                   onDelete: () => _deleteNotification(notification.id),
//                 );
//               },
//             ),
//           );
//         },
//       ),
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
//               Icons.notifications_none,
//               size: 60,
//               color: Colors.grey[400],
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             'No Notifications',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[600],
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             'You\'re all caught up!\nWe\'ll notify you when something important happens.',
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
//               context.read<ProfileProvider>().loadNotifications();
//             },
//             icon: const Icon(Icons.refresh),
//             label: const Text('Refresh'),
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

//   void _handleNotificationTap(NotificationModel notification) {
//     // Mark as read if not already read
//     if (!notification.isRead) {
//       context.read<ProfileProvider>().markNotificationAsRead(notification.id);
//     }

//     // Handle different notification types
//     switch (notification.type) {
//       case 'success':
//         _showSuccessDialog(notification);
//         break;
//       case 'warning':
//         _showWarningDialog(notification);
//         break;
//       case 'error':
//         _showErrorDialog(notification);
//         break;
//       default:
//         _showInfoDialog(notification);
//         break;
//     }
//   }

//   void _deleteNotification(String notificationId) {
//     context.read<ProfileProvider>().deleteNotification(notificationId);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Notification deleted'),
//         backgroundColor: Colors.green,
//       ),
//     );
//   }

//   void _showClearAllDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Clear All Notifications'),
//         content: const Text('Are you sure you want to clear all notifications? This action cannot be undone.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               context.read<ProfileProvider>().clearAllNotifications();
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('All notifications cleared'),
//                   backgroundColor: Colors.green,
//                 ),
//               );
//             },
//             child: const Text('Clear All'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showSuccessDialog(NotificationModel notification) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Row(
//           children: [
//             Icon(Icons.check_circle, color: Colors.green),
//             const SizedBox(width: 8),
//             const Text('Success'),
//           ],
//         ),
//         content: Text(notification.message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showWarningDialog(NotificationModel notification) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Row(
//           children: [
//             Icon(Icons.warning, color: Colors.orange),
//             const SizedBox(width: 8),
//             const Text('Warning'),
//           ],
//         ),
//         content: Text(notification.message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showErrorDialog(NotificationModel notification) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Row(
//           children: [
//             Icon(Icons.error, color: Colors.red),
//             const SizedBox(width: 8),
//             const Text('Error'),
//           ],
//         ),
//         content: Text(notification.message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showInfoDialog(NotificationModel notification) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Row(
//           children: [
//             Icon(Icons.info, color: AppColors.primary),
//             const SizedBox(width: 8),
//             const Text('Information'),
//           ],
//         ),
//         content: Text(notification.message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
// }
