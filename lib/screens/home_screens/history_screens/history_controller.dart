
import 'package:oncash_partner/utils/common_import.dart';
enum HistoryTab { completed, cancelled, dropped }

class HistoryController extends GetxController {

  AllLeadsResponseModel allLeadsResponseModel = AllLeadsResponseModel();
  static HistoryController get to => Get.put(HistoryController());

  final Rx<HistoryTab> selectedHistoryTab = HistoryTab.completed.obs;

  @override
  void onInit() async {
    await allLeadsList();
    super.onInit();
  }

  RxBool isLoading = false.obs;


  List<AllLeadsDatum> get completedLeads {
    return allLeadsResponseModel.data
        ?.where((e) => e.orderStatus == "completed")
        .toList() ??
        [];
  }

  List<AllLeadsDatum> get cancelledLeads {
    return allLeadsResponseModel.data
        ?.where((e) => e.orderStatus == "cancelled")
        .toList() ??
        [];
  }

  List<AllLeadsDatum> get droppedLeads {
    return allLeadsResponseModel.data
        ?.where((e) => e.orderStatus == "reject")
        .toList() ??
        [];
  }

  List<AllLeadsDatum> get currentHistoryLeads {
    return switch (selectedHistoryTab.value) {
      HistoryTab.completed => completedLeads,
      HistoryTab.cancelled => cancelledLeads,
      HistoryTab.dropped => droppedLeads,
    };
  }

  int get currentHistoryLeadsCount => currentHistoryLeads.length;

  String get currentHistoryTabTitle {
    return switch (selectedHistoryTab.value) {
      HistoryTab.completed => "Completed",
      HistoryTab.cancelled => "Cancelled",
      HistoryTab.dropped => "Dropped",
    };
  }


  Future<void> allLeadsList() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getWithToken(ApiUrl.allLeadsList);
      debugPrint("Response body: $response");
      if ( response['success'] == true) {
        final String message =
            response['message'] ?? "List received successfully";
        allLeadsResponseModel = AllLeadsResponseModel.fromJson(response);
        isLoading.value = false;
      } else {
        final String errorMessage = response is Map<String, dynamic>
            ? (response['message'] ?? "Failed receive List")
            : "Invalid response from server";
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      debugPrint("List -----  $e in ALL leads");
     
    } finally {
      isLoading.value = false;
    }
  }

}