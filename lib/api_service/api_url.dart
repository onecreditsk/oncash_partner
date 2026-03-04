class ApiConfig {
  static const String baseUrl = 'https://www.oncash.in';
}

class ApiUrl {
  static const String sendOtp = '/ajax/vendor-app/get_otp.php';
  static const String verifyOtp = '/ajax/vendor-app/verify_otp.php';
  static const String getPickLeadsList = '/ajax/vendor-app/new_list.php';
  static const String updateMPIN = '/ajax/vendor-app/update_mpin_biometric.php';
  static const String verifyMPIN = '/ajax/vendor-app/verify_mpin.php';
  static const String pickLead = '/ajax/vendor-app/pick_leads.php';
  static const String addExecutive = '/ajax/vendor-app/add_employee.php';
  static const String executiveList = '/ajax/vendor-app/employee_list.php';
  static const String updateExecutive = '/ajax/vendor-app/update_employee.php';
  static const String deleteExecutive = '/ajax/vendor-app/delete_employee.php';
  static const String cancelLead = '/ajax/vendor-app/drop_orders.php';
  static const String reasonList = '/ajax/vendor-app/reason_list.php';
  static const String leadIsSeen = '/ajax/vendor-app/is_seen.php';
  static const String confirmLead = '/ajax/vendor-app/complete_orders.php';
  static const String updateFCM = '/ajax/vendor-app/update_fcm_token.php';
  static const String dashboard = '/ajax/vendor-app/dashboard.php';
  static const String liveLeadsList = '/ajax/vendor-app/live_leads.php';
  static const String allLeadsList = '/ajax/vendor-app/all_leads.php';
  static const String assignEmp = '/ajax/vendor-app/assign_order_to_employe.php';
  static const String profile = '/ajax/vendor-app/vendor_profile.php';
  static const String accDelete = '/ajax/vendor-app/vendor_account_delete.php';
  static const String resetMPIN = '/ajax/vendor-app/reset_mpin.php';
  static const String editProfilePhoto = '/ajax/vendor-app/update_vendor_profile.php';
  static const String notification = '/ajax/vendor-app/notification_list.php';
  static const String notificationDelete = '/ajax/vendor-app/notification_list_delete.php';
  static const String notificationView = '/ajax/vendor-app/notification_list_delete.php';
  static const String reschedule = '/ajax/vendor-app/update_schedule.php';
  static const String support = '/ajax/vendor-app/support.php';
}