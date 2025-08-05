
class ApiConstants {
  static const String baseUrl = 'https://apis-pettrack-production.up.railway.app';
  static const String apiVersion = '/api/v1';
  
  // Health Check
  static const String health = '/health';
  
  // Authentication Endpoints
  static const String authBase = '$apiVersion/auth';
  static const String debug = '$authBase/debug';
  static const String login    = '$authBase/login'; 
  static const String register = '$authBase/register';
  static const String requestOtp = '$authBase/otp/request';
  static const String verifyOtp = '$authBase/otp/verify';
  static const String refreshToken = '$authBase/refresh';
  static const String googleLogin = '$authBase/google';
  static const String appleLogin = '$authBase/apple';
  static const String logout = '$authBase/logout';
  static const String logoutAll = '$authBase/logout-all';
  static const String profile = '$authBase/profile';
  
  // Pets Endpoints
  static const String petsBase = '$apiVersion/pets';
  static const String createPet = petsBase;
  static const String getUserPets = petsBase;
  static const String speciesBreeds = '$petsBase/species-breeds';
  static const String vaccineTypes = '$petsBase/vaccine-types';
  static String getPetById(String petId) => '$petsBase/$petId';
  static String updatePet(String petId) => '$petsBase/$petId';
  static String deletePet(String petId) => '$petsBase/$petId';
  static String addVaccinations(String petId) => '$petsBase/$petId/vaccinations';
  static String getVaccinations(String petId) => '$petsBase/$petId/vaccinations';
  
  // QR Codes Endpoints
  static const String qrBase = '$apiVersion/qr';
  static String scanQrCode(String qrCodeString) => '$qrBase/$qrCodeString/scan';
  static const String availableQrCodes = '$qrBase/available';
  static String assignQrToPet(String petId) => '$qrBase/pets/$petId/assign';
  static String getPetQrCodes(String petId) => '$qrBase/pets/$petId/codes';
  //made by me for resolving error
  static const String qrCodes = '$qrBase/pets';

  static String getPetScans(String petId) => '$qrBase/pets/$petId/scans';
  static String activateQrCode(String qrId) => '$qrBase/$qrId/activate';
  
  // Payments Endpoints
  static const String paymentsBase = '$apiVersion/payments';
  static const String createOrder = '$paymentsBase/create-order';
  static String verifyPayment(String paymentEventId) => '$paymentsBase/$paymentEventId/verify';
  static const String razorpayWebhook = '$paymentsBase/webhook/razorpay';
  static const String paymentHistory = paymentsBase;
  static String refundPayment(String paymentEventId) => '$paymentsBase/$paymentEventId/refund';
  
  // Notifications Endpoints
  static const String notificationsBase = '$apiVersion/notifications';
  static const String getNotifications = notificationsBase;
  static String markAsRead(String notificationId) => '$notificationsBase/$notificationId/read';
  static const String markAllAsRead = '$notificationsBase/read-all';
  static String deleteNotification(String notificationId) => '$notificationsBase/$notificationId';
  static const String notificationPreferences = '$notificationsBase/preferences';
  static const String updatePreferences = '$notificationsBase/preferences';
  static const String registerDevice = '$notificationsBase/devices/register';
  static const String testNotification = '$notificationsBase/test';
  
  // Support Endpoints
  static const String supportBase = '$apiVersion/support';
  static const String createTicket = '$supportBase/tickets';
  static const String getUserTickets = '$supportBase/tickets';
  static String getTicketById(String ticketId) => '$supportBase/tickets/$ticketId';
  static String addMessage(String ticketId) => '$supportBase/tickets/$ticketId/messages';
  static String updateTicketStatus(String ticketId) => '$supportBase/tickets/$ticketId/status';
  static String assignTicket(String ticketId) => '$supportBase/tickets/$ticketId/assign';
  static const String ticketStatistics = '$supportBase/statistics';
  static const String adminTickets = '$supportBase/admin/tickets';
}
