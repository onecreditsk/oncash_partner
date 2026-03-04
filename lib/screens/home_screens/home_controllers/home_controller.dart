import 'package:oncash_partner/models/dashboard_response_model.dart';
import 'package:oncash_partner/models/notifications_response_model.dart';
import 'package:oncash_partner/utils/common_import.dart';

class HomeController extends GetxController {
  static HomeController get to => Get.put(HomeController());

  final GlobalKey<FormState> otpKey = GlobalKey<FormState>();
  final RxBool isShowRedDot  = false.obs;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  // Observable for the executive image
  var executiveImage = Rx<File?>(null);

  void setExecutiveImage(File image) {
    executiveImage.value = image;
  }

  void clearExecutiveImage() {
    executiveImage.value = null;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getDashboard();
    getNotificationList();
    super.onInit();
  }

  void clearAllFields() {
    nameController.clear();
    phoneNumberController.clear();
    executiveImage.value = null;
    // Note: update() is not needed with Rx/Obx, but kept if you use GetBuilder elsewhere
    update();
  }

  RxBool isLoading = false.obs;
  DashboardResponseModel dashboardResponseModel = DashboardResponseModel();
  NotificationResponseModel notificationResponseModel = NotificationResponseModel();

  Future<void> getDashboard() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getWithToken(ApiUrl.dashboard);
      debugPrint("Response body: $response");
      if ( response['success'] == true) {
        dashboardResponseModel  =  DashboardResponseModel.fromJson(response);
        isLoading.value = false;
      } else {
        isLoading.value = false;
        final String errorMessage = response is Map<String, dynamic>
            ? (response['message'] ?? "Failed receive List")
            : "Invalid response from server";
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      debugPrint("List -----  $e");
     
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> getNotificationList() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getWithToken(ApiUrl.notification);
      debugPrint("Response body: $response");
      if ( response['success'] == true) {
        notificationResponseModel  =  NotificationResponseModel.fromJson(response);
        if(notificationResponseModel.data != null ){
          notificationResponseModel.data!.forEach((element) {
            if(element.status == 'unread' && isShowRedDot.value == false){
              isShowRedDot.value = true;
            }
          });
        }
        isLoading.value = false;
      } else {
        isLoading.value = false;
        final String errorMessage = response is Map<String, dynamic>
            ? (response['message'] ?? "Failed receive List")
            : "Invalid response from server";
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      debugPrint("List -----  $e");
     
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> notificationDelete() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getWithToken(ApiUrl.notificationDelete);
      debugPrint("Response body: $response");
      if ( response['success'] == true) {
         isShowRedDot.value = false;
        isLoading.value = false;
      } else {
        isLoading.value = false;
        final String errorMessage = response is Map<String, dynamic>
            ? (response['message'] ?? "Failed receive List")
            : "Invalid response from server";
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      debugPrint("List -----  $e");
     
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneNumberController.dispose();
    super.onClose();
  }
}