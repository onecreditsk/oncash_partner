import 'package:oncash_partner/utils/common_import.dart';

class CommonController extends GetxController {
  static CommonController get to => Get.put(CommonController());
}

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController());
    Get.put<MPINController>(MPINController());
  }
}

class SessionStorage {
  static final GetStorage _storage = GetStorage('persistent_auth_box');

  // Keys
  static const String _tokenKey = 'token';
  static const String _userIdKey = 'user_id';
  static const String _keyKey = 'key';
  static const String _phone = 'phone';
  static const String _fcmTokenKey = 'fcm_token';

  // Save session data
  static Future<void> saveLoginData({
    required String token,
    required String userId,
    required String key,
  }) async {
    await _storage.write(_tokenKey, token);
    await _storage.write(_userIdKey, userId);
    await _storage.write(_keyKey, key);
  }


  static Future<void>  savePhone({
    required String phone,
    }) async {
    await _storage.write(_phone, phone);
  }

  // Getters
  static String? get token => _storage.read(_tokenKey);
  static String? get userId => _storage.read(_userIdKey);
  static String? get key => _storage.read(_keyKey);
  static String? get fcmToken => _storage.read(_fcmTokenKey);
  static String? get phone => _storage.read(_phone);

  // Check if user is logged in
  static bool get isLoggedIn => token != null && token!.isNotEmpty;

  // Clear all session data (logout)
  static Future<void> clearAll() async {
    final String? fcmToken = _storage.read(_fcmTokenKey);

    await _storage.erase(); // clears everything

    if (fcmToken != null && fcmToken.isNotEmpty) {
      await _storage.write(_fcmTokenKey, fcmToken);
    }
  }


  // Save FCM token separately
  static Future<void> saveFcmToken(String token) async {
    await _storage.write(_fcmTokenKey, token);
  }
}