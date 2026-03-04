
import 'package:oncash_partner/models/profile_response_model.dart';
import 'package:oncash_partner/utils/common_import.dart';


class ProfileController extends GetxController {
  static ProfileController get to => Get.put(ProfileController());

  // =========================
  // MODELS
  // =========================
  final profileResponseModel = Rxn<ProfileResponseModel>();


  // =========================
  // OBSERVABLES
  // =========================
  final isLoading = false.obs;
  final rating = 0.0.obs;

  /// Profile photo
  final selectedImage = Rxn<XFile>();

  /// OTP
  final otpSent = false.obs;
  final verifyingField = ''.obs;

  final RxString  userImageUrl = ''.obs;
  final RxString  companyPhone = ''.obs;
  final RxString  wtsapp = ''.obs;
  final RxString  email = ''.obs;

  // =========================
  // TEXT CONTROLLERS
  // =========================
  final nameController = TextEditingController();
  final roleController = TextEditingController();
  final aboutController = TextEditingController();
  final shopNameController = TextEditingController();
  final locationController = TextEditingController();
  final contactController = TextEditingController();
  final emailController = TextEditingController();
  final businessHoursController = TextEditingController();
  final servicesController = TextEditingController();
  final otpController = TextEditingController();

  /// Proof document
  final Rx<XFile?> proofDocumentPhoto = Rx<XFile?>(null);

  final formKey = GlobalKey<FormState>();

  // =========================
  // LIFECYCLE
  // =========================
  @override
  void onInit() {
    super.onInit();
    fetchProfile();
    support();
  }


  // =========================
  // API CALLS
  // =========================
  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;

      final response = await ApiService.getWithToken(ApiUrl.profile);
      debugPrint("Profile API Response: $response");

      if (response['success'] == true) {
        profileResponseModel.value =
            ProfileResponseModel.fromJson(response);

        print("Response------- ${profileResponseModel.value?.data?.mpin}");

        rating.value =
            (response['rating'] ?? 0).toDouble();
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to load profile",
        );
      }
    } catch (e) {
      debugPrint("Profile fetch error: $e");
      Get.snackbar("Error", "Unable to load profile");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updatePhoto() async {
    if (selectedImage.value == null) return;

    try {
      isLoading.value = true;

      final response = await ApiService.postWithToken(
        ApiUrl.editProfilePhoto,
        {},
        Get.context!,
        file: selectedImage.value,
        fileKeyName: "vendor_photo",
      );

      if (response['success'] == true) {
        Get.snackbar(
          "Success",
          response['message'] ?? "Profile photo updated",
        );

        selectedImage.value = null;
        await fetchProfile();
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to update photo",
          backgroundColor: AppColors.errorRed.withOpacity(0.7),
        );
      }
    } catch (e) {
      debugPrint("Photo upload error: $e");
      Get.snackbar("Error", "Photo upload failed");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAcc() async {
    try {
      isLoading.value = true;

      final response = await ApiService.getWithToken(ApiUrl.accDelete);
      debugPrint("Delete account response: $response");

      if (response['success'] == true) {
        Get.snackbar("Success", response['message'] ?? "Account deleted");
        SessionStorage.clearAll();
        Get.offAllNamed('/login');
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Account deletion failed",
        );
      }
    } catch (e) {
      debugPrint("Delete account error: $e");
      
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> support() async {
    try {
      isLoading.value = true;

      final response = await ApiService.getWithToken(ApiUrl.support);

      if (response['success'] == true) {
        companyPhone.value = response['data']['corporate_phone'];
        wtsapp.value = response['data']['corporate_whatsapp'];
        email.value = response['data']['email'];

      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Account deletion failed",
        );
      }
    } catch (e) {
      debugPrint("Delete account error: $e");

    } finally {
      isLoading.value = false;
    }
  }


  // =========================
  // OTP
  // =========================
  void sendOtp(String field) async {
    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2));

    isLoading.value = false;
    otpSent.value = true;
    verifyingField.value = field;

    Get.snackbar(
      'OTP Sent',
      'Check your $field for verification code',
    );
  }

  bool verifyOtp(String otp) {
    return otp == '123456';
  }

  // =========================
  // MENU ITEMS
  // =========================
  final List<RxMap<String, dynamic>> menuItems = [
    {
      'icon': Icons.person_outline,
      'label': 'Profile',
      'color': AppColors.darkGreenColor,
      'onTap': '/profile_screen',
    }.obs,
    {
      'icon': Icons.history,
      'label': 'History',
      'color': Colors.teal,
      'onTap': '/history_screen',
    }.obs,
    {
      'icon': Icons.people_outline,
      'label': 'Executives',
      'color': Colors.purple,
      'onTap': '/executive_list',
    }.obs,
    {
      'icon': Icons.headset_mic_outlined,
      'label': 'Support',
      'color': Colors.orange,
      'onTap': '/support',
    }.obs,
    {
      'icon': Icons.privacy_tip_outlined,
      'label': 'Privacy Policy & Terms',
      'color': Colors.green,
      'onTap': 'https://oncash.in/privacy-terms-vendor-app',
    }.obs,
  ];

  // =========================
  // LOGOUT
  // =========================
  void logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              Future.delayed(const Duration(milliseconds: 1000), () {
                Get.back();
                SessionStorage.clearAll();
                Get.offAllNamed('/login');
              });
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // DISPOSE
  // =========================
  @override
  void onClose() {
    nameController.dispose();
    roleController.dispose();
    aboutController.dispose();
    shopNameController.dispose();
    locationController.dispose();
    contactController.dispose();
    emailController.dispose();
    businessHoursController.dispose();
    servicesController.dispose();
    otpController.dispose();
    super.onClose();
  }
}
