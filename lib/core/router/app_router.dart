// lib/core/router/app_router.dart

import 'package:flutter/material.dart';
import '../../presentation/auth/screens/splash_screen.dart';
import '../../presentation/auth/screens/onboarding_screen.dart';
import '../../presentation/auth/screens/login_screen.dart';
import '../../presentation/auth/screens/otp_verification_screen.dart';
import '../../presentation/auth/screens/parent_selection_screen.dart';
import '../../presentation/registration/screens/pet_registration_screen.dart';
import '../../presentation/registration/screens/fill_details_screen.dart';
import '../../presentation/registration/screens/applicant_info_screen.dart';
import '../../presentation/registration/screens/pet_info_screen.dart';
import '../../presentation/registration/screens/checkout_screen.dart';
import '../../presentation/registration/screens/payment_screen.dart';
import '../../presentation/registration/screens/success_screen.dart';
import '../../presentation/home/screens/main_navigation_screen.dart';
import '../../presentation/pets/screens/my_pets_screen.dart';
import '../../presentation/pets/screens/pet_details_screen.dart';
import '../../presentation/pets/screens/add_pet_screen.dart';
import '../../presentation/pets/screens/pet_checkout_screen.dart';
import '../../presentation/scan/screens/scan_history_screen.dart';
import '../../presentation/scan/screens/scan_list_screen.dart';
import '../../presentation/scan/screens/scan_details_screen.dart';
import '../../presentation/profile/screens/profile_screen.dart';
import '../../presentation/profile/screens/edit_profile_screen.dart';
import '../../presentation/profile/screens/notifications_screen.dart';
import '../../presentation/profile/screens/orders_screen.dart';
import '../../presentation/profile/screens/help_support_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String otpVerification = '/otp-verification';
  static const String parentSelection = '/parent-selection';
  static const String petRegistration = '/pet-registration';
  static const String fillDetails = '/fill-details';
  static const String applicantInfo = '/applicant-info';
  static const String petInfo = '/pet-info';
  static const String checkout = '/checkout';
  static const String payment = '/payment';
  static const String success = '/success';
  static const String mainNavigation = '/main';
  static const String myPets = '/my-pets';
  static const String petDetails = '/pet-details';
  static const String addPet = '/add-pet';
  static const String petCheckout = '/pet-checkout';
  static const String scanHistory = '/scan-history';
  static const String scanList = '/scan-list';
  static const String scanDetails = '/scan-details';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String notifications = '/notifications';
  static const String orders = '/orders';
  static const String helpSupport = '/help-support';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case otpVerification:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => OtpVerificationScreen(
            phoneNumber: args['phoneNumber'],
          ),
        );
      case parentSelection:
        return MaterialPageRoute(builder: (_) => const ParentSelectionScreen());
      case petRegistration:
        return MaterialPageRoute(builder: (_) => const PetRegistrationScreen());
      case fillDetails:
        return MaterialPageRoute(builder: (_) => const FillDetailsScreen());
      case applicantInfo:
        return MaterialPageRoute(builder: (_) => const ApplicantInfoScreen());
      case petInfo:
        return MaterialPageRoute(builder: (_) => const PetInfoScreen());
      case checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());
      case payment:
        return MaterialPageRoute(builder: (_) => const PaymentScreen());
      case success:
        return MaterialPageRoute(builder: (_) => const SuccessScreen());
      case mainNavigation:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());
      case myPets:
        return MaterialPageRoute(builder: (_) => const MyPetsScreen());
      case petDetails:
        final petId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => PetDetailsScreen(petId: petId),
        );
      case addPet:
        return MaterialPageRoute(builder: (_) => const AddPetScreen());
      case petCheckout:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => PetCheckoutScreen(
            petData: args['petData'] as Map<String, dynamic>,
            totalAmount: args['totalAmount'] as double,
          ),
        );
      case scanHistory:
        return MaterialPageRoute(builder: (_) => const ScanHistoryScreen());
      case scanList:
        return MaterialPageRoute(builder: (_) => const ScanListScreen());
      case scanDetails:
        final scanId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ScanDetailsScreen(scanId: scanId),
        );
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      // case editProfile:
      //   return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      // case notifications:
      //   return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      // case orders:
      //   return MaterialPageRoute(builder: (_) => const OrdersScreen());
      // case helpSupport:
        // return MaterialPageRoute(builder: (_) => const HelpSupportScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
