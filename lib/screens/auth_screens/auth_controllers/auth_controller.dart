
import 'package:oncash_partner/utils/common_import.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find<AuthController>();

  // =========================
  // FOCUS
  // =========================
  late FocusNode otpFocus;

  // =========================
  // OBSERVABLES
  // =========================
  final RxInt countdown = 30.obs;
  final RxBool canResend = false.obs;
  final RxBool isTimerRunning = false.obs;
  final RxBool hasError = false.obs;
  final RxBool isLoading = false.obs;
  final RxString token = ''.obs;
  final RxString userId = ''.obs;
  final RxBool mpin = false.obs;


  Timer? _timer;

  // =========================
  // LIFECYCLE
  // =========================
  @override
  void onInit() {
    super.onInit();
    initializeControllers();

  }

  void initializeControllers() {
    otpFocus = FocusNode();
  }


  // =========================
  // TIMER
  // =========================
  void startTimer() {
    _timer?.cancel();

    countdown.value = 30;
    canResend.value = false;
    isTimerRunning.value = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        canResend.value = true;
        isTimerRunning.value = false;
        timer.cancel();
      }
    });
  }

  void resendOTP() {
    if (!canResend.value) return;
    handleLogin(SessionStorage.phone);
    startTimer();
  }

  // =========================
  // LOGIN FLOW
  // =========================
  Future<void> handleLogin(phoneNumberController) async {
    try {
      isLoading.value = true;

      final phone = phoneNumberController;
      if (phone.length != 10) {
        Get.snackbar("Error", "Please enter a valid 10-digit phone number");
        return;
      }

      final response = await ApiService.get("${ApiUrl.sendOtp}?phone=$phone");

      if (response['success'] == true) {
        Get.snackbar(response['message'] ?? "OTP Sent", "OTP sent to $phone");
        SessionStorage.savePhone(phone: phoneNumberController);

      } else {
        Get.snackbar("Error", response['message'] ?? "OTP failed");
      }
    } catch (e) {
      debugPrint("Login Error: $e");
  
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp(otpController) async {
    try {
      isLoading.value = true;
      final response = await ApiService.get(
        "${ApiUrl.verifyOtp}?phone=${SessionStorage.phone}&otp=$otpController",
      );

      // Add null check for response
      if (response == null) {
        Get.snackbar("Error", "No response from server");
        isLoading.value = false;
        return;
      }

      if (response['success'] == true) {
        token.value = response['token']?.toString() ?? '';
        userId.value = response['id']?.toString() ?? '';
        mpin.value = response['mpin'] as bool? ?? false;
        await SessionStorage.saveLoginData(
          token: token.value,
          userId: userId.value,
          key: mpin.value ? "true" : "false",
        );
        Get.snackbar(
          "Success",
          response['message']?.toString() ?? "OTP Verified",
        );
        debugPrint(
          "MPIN --- ${SessionStorage.key} | type: ${mpin.value.runtimeType} ${MPINController.to.isReset.value}",
        );
        // Navigation logic
        if (MPINController.to.isReset.value == true) {
          // After reset flow → go to CREATE new MPIN
          Get.toNamed('/mpin_screen');
          MPINController.to.isReset.value = false;
        } else {
          if ( mpin.value) {
            // Normal flow → VERIFY existing MPIN
            Get.toNamed('/mpin_screen', arguments: "token");
          } else {
            // First time → CREATE MPIN
            Get.toNamed('/mpin_screen');
          }
        }
      } else {
        Get.snackbar(
          "Error",
          response['message']?.toString() ?? "OTP verification failed",
        );
      }
    } catch (e) {
      debugPrint("Verify OTP Error: $e");
  
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateFCM() async {
    try {
      isLoading.value = true;
      final body = {
        "firebase_token": SessionStorage.fcmToken,
      };
      debugPrint("📡 Sending FCM/APNS token to backend ---- ${SessionStorage.fcmToken}");
      final response = await ApiService.postWithToken(
        ApiUrl.updateFCM,
        body,
        Get.context!,
      );
      if (response['success'] == true) {
        debugPrint("✅ FCM token updated successfully");
        HomeController.to.getDashboard();
      } else {
        debugPrint("⚠️ FCM update failed: ${response['message']}");
      }
    } catch (e) {
      debugPrint("❌ FCM Error: $e");
    } finally {
      isLoading.value = false;
      HomeController.to.getDashboard();
      Get.offAllNamed("/nav_bar");

    }
  }

  // =========================
  // DISPOSE
  // =========================
  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

class MPINController extends GetxController {
  static MPINController get to => Get.find();
  // Observables
  final RxBool hasError = false.obs;
  final RxBool isBioMetrics = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isReset = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  void clearAll() {
    hasError.value = false;
  }

  @override
  void onClose() {
    super.onClose();
  }

  // MPIN Methods
  Future<void> setMPIN(mpinController, confirmMpinController) async {
    isLoading.value = true;
    final body = {"mpin": mpinController, "biometric": isBioMetrics.value};

    try {
      final response = await ApiService.postWithToken(
        ApiUrl.updateMPIN,
        body,
        Get.context!,
      );

      if (response['success'] == true) {
        Get.snackbar("Success", response['message']);
        // Clear controllers
        clearAll();
        // Update key in session storage to true
        await SessionStorage.saveLoginData(
          token: SessionStorage.token ?? '',
          userId: SessionStorage.userId ?? '',
          key: "true",
        );
        HomeController.to.getDashboard();
        // Navigate to nav bar
        Get.offAllNamed('/nav_bar');

      } else {
        Get.snackbar("Error", response['message']);
      }
    } catch (e) {
      debugPrint("Set MPIN Error: $e");
  
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyMPIN(mpinController) async {
    try {
      isLoading.value = true;

      final body = {"mpin": mpinController, "id": SessionStorage.userId};

      final response = await ApiService.postWithToken(
        ApiUrl.verifyMPIN,
        body,
        Get.context!,
      );

      if (response['success'] == true) {
        print("Success----  calling FCM");
        HomeController.to.getDashboard();
        AuthController.to.updateFCM();
      } else {
        _handleMpinError(response['message']);
      }
    } catch (e) {
      debugPrint("Verify MPIN Error: $e");
      _handleMpinError("Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetMPIN(resetMPINCtrl) async {
    try {
      isLoading.value = true;
      final body = {"mpin": resetMPINCtrl};
      final response = await ApiService.postWithToken(
        ApiUrl.resetMPIN,
        body,
        Get.context!,
      );
      if (response['success'] == true) {
        Get.offAllNamed("/otp");
      } else {
        Get.snackbar("Error", response['message']);
      }
    } catch (e) {
      debugPrint("Reset MPIN Error: $e");
  
    } finally {
      isLoading.value = false;
    }
  }

  void _handleMpinError(String? message) {
    hasError.value = true;

    Future.delayed(const Duration(milliseconds: 500), () {
      hasError.value = false;
    });
    Get.snackbar("Error", message ?? "Invalid MPIN");
  }
}
