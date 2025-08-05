// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../../core/constants/colors.dart';
// import '../../common/widgets/custom_text_field.dart';
// import '../../common/widgets/custom_button.dart';
// import '../../common/widgets/loading_widget.dart';
// import '../providers/profile_provider.dart';

// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({Key? key}) : super(key: key);

//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _addressController = TextEditingController();
//   final _emergencyContactController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadUserData();
//     });
//   }

//   void _loadUserData() {
//     final profileProvider = context.read<ProfileProvider>();
//     final user = profileProvider.user;
    
//     if (user != null) {
//       _nameController.text = user.name;
//       _phoneController.text = user.phone ?? '';
//       _addressController.text = user.address ?? '';
//       _emergencyContactController.text = user.emergencyContact ?? '';
//     }
//   }

//   void _saveProfile() async {
//     if (_formKey.currentState!.validate()) {
//       final profileProvider = context.read<ProfileProvider>();
      
//       try {
//         await profileProvider.updateProfile({
//           'name': _nameController.text.trim(),
//           'phone': _phoneController.text.trim(),
//           'address': _addressController.text.trim(),
//           'emergencyContact': _emergencyContactController.text.trim(),
//         });
        
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('Profile updated successfully!'),
//               backgroundColor: Colors.green,
//             ),
//           );
//           Navigator.pop(context);
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('Failed to update profile: ${e.toString()}'),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: const Text('Edit Profile'),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: Consumer<ProfileProvider>(
//         builder: (context, profileProvider, child) {
//           if (profileProvider.isLoading) {
//             return const LoadingWidget();
//           }

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Profile Picture Section
//                   Center(
//                     child: Column(
//                       children: [
//                         Container(
//                           width: 120,
//                           height: 120,
//                           decoration: BoxDecoration(
//                             color: Colors.grey[200],
//                             borderRadius: BorderRadius.circular(60),
//                             border: Border.all(color: AppColors.primary, width: 3),
//                           ),
//                           child: profileProvider.user?.profileImage != null
//                               ? ClipRRect(
//                                   borderRadius: BorderRadius.circular(57),
//                                   child: Image.network(
//                                     profileProvider.user!.profileImage!,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (context, error, stackTrace) {
//                                       return Icon(
//                                         Icons.person,
//                                         size: 60,
//                                         color: Colors.grey[600],
//                                       );
//                                     },
//                                   ),
//                                 )
//                               : Icon(
//                                   Icons.person,
//                                   size: 60,
//                                   color: Colors.grey[600],
//                                 ),
//                         ),
//                         const SizedBox(height: 16),
//                         TextButton.icon(
//                           onPressed: () {
//                             // TODO: Implement image picker
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text('Image picker coming soon!'),
//                               ),
//                             );
//                           },
//                           icon: const Icon(Icons.camera_alt),
//                           label: const Text('Change Photo'),
//                           style: TextButton.styleFrom(
//                             foregroundColor: AppColors.primary,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   const SizedBox(height: 32),
                  
//                   // Form Fields
//                   Container(
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 10,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         CustomTextField(
//                           controller: _nameController,
//                           label: 'Full Name',
//                           hint: 'Enter your full name',
//                           validator: (value) {
//                             if (value == null || value.trim().isEmpty) {
//                               return 'Please enter your name';
//                             }
//                             return null;
//                           },
//                         ),
                        
//                         const SizedBox(height: 16),
                        
//                         CustomTextField(
//                           controller: _phoneController,
//                           label: 'Phone Number',
//                           hint: 'Enter your phone number',
//                           keyboardType: TextInputType.phone,
//                         ),
                        
//                         const SizedBox(height: 16),
                        
//                         CustomTextField(
//                           controller: _addressController,
//                           label: 'Address',
//                           hint: 'Enter your address',
//                           maxLines: 3,
//                         ),
                        
//                         const SizedBox(height: 16),
                        
//                         CustomTextField(
//                           controller: _emergencyContactController,
//                           label: 'Emergency Contact',
//                           hint: 'Enter emergency contact number',
//                           keyboardType: TextInputType.phone,
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   const SizedBox(height: 24),
                  
//                   // Account Information
//                   Container(
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 10,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Account Information',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.grey[800],
//                           ),
//                         ),
//                         const SizedBox(height: 16),
                        
//                         _buildInfoRow('Email', profileProvider.user?.email ?? ''),
//                         _buildInfoRow('Member Since', 
//                           profileProvider.user?.createdAt != null 
//                             ? '${profileProvider.user!.createdAt.day}/${profileProvider.user!.createdAt.month}/${profileProvider.user!.createdAt.year}'
//                             : 'N/A'
//                         ),
//                         _buildInfoRow('Email Verified', 
//                           profileProvider.user?.isEmailVerified == true ? 'Yes' : 'No'
//                         ),
//                         _buildInfoRow('Phone Verified', 
//                           profileProvider.user?.isPhoneVerified == true ? 'Yes' : 'No'
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   const SizedBox(height: 32),
                  
//                   // Save Button
//                   CustomButton(
//                     text: 'Save Changes',
//                     onPressed: _saveProfile,
//                     isLoading: profileProvider.isLoading,
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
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
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _phoneController.dispose();
//     _addressController.dispose();
//     _emergencyContactController.dispose();
//     super.dispose();
//   }
// }
