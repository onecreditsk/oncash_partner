import 'package:intl/intl.dart';
import 'package:oncash_partner/api_service/api_service.dart';
import 'package:oncash_partner/models/all_leads_response_model.dart';
import 'package:oncash_partner/models/cancel_lead_reason_response_model.dart' hide Datum;
import 'package:oncash_partner/models/live_leads_response_model.dart';
import 'package:oncash_partner/models/pick_leads_response_model.dart' hide Datum;
import 'package:oncash_partner/utils/common_import.dart';

enum LeadTab { all, today, reschedule }
enum HistoryTab { completed, cancelled, dropped }

class LeadsController extends GetxController {
  static LeadsController get to => Get.put(LeadsController());

  final Rx<LeadTab> selectedTab = LeadTab.all.obs;
  final RxInt deviceTabIndex = 0.obs;
  final RxInt currentStep = 0.obs;
  final Rx<XFile?> proofDocumentPhoto = Rx<XFile?>(null);
  final Rx<XFile?> secondProofDocument = Rx<XFile?>(null);
  final ImagePicker _picker = ImagePicker();
  RxBool isLoading = false.obs;
  PickLeadsResponseModel pickLeadsResponseModel = PickLeadsResponseModel();
  LiveLeadsResponseModel liveLeadsResponseModel = LiveLeadsResponseModel();
  LiveLeadsResponseModel todayLeadsResponseModel = LiveLeadsResponseModel();

  CancelLeadReasonResponseModel cancelLeadsResponseModel = CancelLeadReasonResponseModel();
  final RxString orderId = "".obs;
  final RxString exeId = "".obs;
  final RxString exeName = "".obs;
  String? selectedReason;
  String? selectedReasonId;
  final RxInt detailIndex = 0.obs;

  // ────────────────────────────────────────────────
  // New fields for separated today's & ongoing lists
  final RxList<LiveData> todayPickupLeads = <LiveData>[].obs;
  final RxList<LiveData> ongoingLiveLeads  = <LiveData>[].obs;

  final RxInt todayPickupCount = 0.obs;
  final RxInt ongoingCount     = 0.obs;
  final RxString selectedMobNo = "".obs;
  // ────────────────────────────────────────────────

  void nextStep() {
    if (currentStep.value < 3) {
      currentStep.value++;
    }
  }

  void previousStep(){
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  @override
  void onInit() async {
    selectedMobNo.value = "";
    await pickList();
    await liveLeadsList();
    await reasonList();
    super.onInit();
  }

  void submitProof(BuildContext context, String imei1, imei2) {
    confirmLead(
      context: context,
      imei1: imei1,
      imei2: imei2
    );
  }

  Rx<DateTime> selectedRescheduleDate = DateTime.now().obs;
  RxInt selectedTimeSlotIndex = (-1).obs;

  final List<String> availableTimeSlots = [
    "10 am to 2 pm",
    "2 pm to 6 pm",
    // Add more slots if needed
  ];

  Future<void> rescheduleOrder() async {
    if (selectedTimeSlotIndex.value == -1) {
      Get.snackbar("Error", "Please select a time slot");
      return;
    }

    final String formattedDate =
    DateFormat('yyyy-MM-dd').format(selectedRescheduleDate.value);
    final String selectedTime = availableTimeSlots[selectedTimeSlotIndex.value];

    final body = {
      "order_id": orderId.value,
      "shipping_pickup_date": formattedDate,
      "shipping_pickup_time": selectedTime,
    };

    try {
      isLoading.value = true;
      final response = await ApiService.postWithToken(
        ApiUrl.reschedule,
        body,
        Get.context!,
      );

      if (response['success'] == true) {
        Get.back();
        Get.snackbar("Success", response['message'] ?? "Rescheduled successfully");
        await liveLeadsList(); // Refresh leads
      } else {
        Get.snackbar("Error", response['message'] ?? "Failed to reschedule");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to reschedule");
    } finally {
      isLoading.value = false;
    }
  }

  void getTodayLeads() {
    final allLeads = liveLeadsResponseModel.data ?? [];

    final todayDate = DateTime.now();
    final today = DateFormat('yyyy-MM-dd').format(todayDate);

    final todayLeads = allLeads.where((lead) {
      final pickupDate = lead.shipping?.pickupDate;
      if (pickupDate == null) return false;
      return pickupDate == today;
    }).toList();

    todayLeadsResponseModel = LiveLeadsResponseModel(
      success: true,
      data: todayPickupLeads.toList(),
    );
  }

  Future<void> pickProofDocument() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image != null) {
      proofDocumentPhoto.value = XFile(image.path);
    }
  }

  void clearProofDocument() => proofDocumentPhoto.value = null;

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> pickList() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getWithToken(ApiUrl.getPickLeadsList);
      if (response['success'] == true) {
        final String message =
            response['message'] ?? "List received successfully";
        pickLeadsResponseModel = PickLeadsResponseModel.fromJson(response);

        isLoading.value = false;
      } else {
        final String errorMessage = response is Map<String, dynamic>
            ? (response['message'] ?? "Failed receive List")
            : "Invalid response from server";
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      debugPrint("List -----  $e in pickList");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> liveLeadsList() async {
    try {
      isLoading.value = true;

      final response = await ApiService.getWithToken(ApiUrl.liveLeadsList);
      liveLeadsResponseModel = LiveLeadsResponseModel(success: true, data: []);
      todayPickupLeads.clear();
      ongoingLiveLeads.clear();

      List<LiveData> allLeads = [];

      if (response is List<dynamic>) {
        // Direct array response
        allLeads = response
            .whereType<Map<String, dynamic>>()
            .map((json) => LiveData.fromJson(json))
            .toList();
      } else if (response is Map<String, dynamic>) {
        // Wrapper response { "success": true, "data": [...] }
        if (response['success'] == true) {
          final dataList = response['data'];
          if (dataList is List<dynamic>) {
            allLeads = dataList
                .whereType<Map<String, dynamic>>()
                .map((json) => LiveData.fromJson(json))
                .toList();
          }
        } else {
          Get.snackbar("Error", response['message'] ?? "API error");
          return;
        }
      } else {
        Get.snackbar("Error", "Invalid response format");
        return;
      }
      debugPrint("Parsed ${allLeads.length} leads | Today: ${todayPickupLeads.length} | Ongoing: ${ongoingLiveLeads.length}");

      // 1. Store ALL leads correctly
      liveLeadsResponseModel = LiveLeadsResponseModel(
        success: true,
        data: allLeads,
      );

      // Clear separated lists
      todayPickupLeads.clear();
      ongoingLiveLeads.clear();

      final now = DateTime.now();
      final todayMidnight = DateTime(now.year, now.month, now.day);

      // Separate leads based on pickup date
      for (var lead in allLeads) {
        String? rawDate = lead.shipping?.pickupDate?.trim();

        if (rawDate == null || rawDate.isEmpty) {
          ongoingLiveLeads.add(lead);
          continue;
        }

        DateTime? parsedDate;

        // Try multiple common date formats (covers "05 Feb 2026", "2026-02-05", etc.)
        final formats = [
          DateFormat('dd MMM yyyy', 'en_US'),
          DateFormat('dd MMMM yyyy', 'en_US'),
          DateFormat('dd-MM-yyyy'),
          DateFormat('dd/MM/yyyy'),
          DateFormat('yyyy-MM-dd'),
        ];

        for (var format in formats) {
          try {
            parsedDate = format.parse(rawDate);
            break;
          } catch (_) {}
        }

        // Fallback to DateTime.tryParse
        if (parsedDate == null) {
          parsedDate = DateTime.tryParse(rawDate);
        }

        if (parsedDate != null) {
          final leadDate = DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
          if (leadDate.isAtSameMomentAs(todayMidnight)) {
            todayPickupLeads.add(lead);           // Today's leads
          } else {
            ongoingLiveLeads.add(lead);           // Ongoing (not today)
          }
        } else {
          ongoingLiveLeads.add(lead);             // Unparseable date → treat as ongoing
        }
      }

      // Update counts
      todayPickupCount.value = todayPickupLeads.length;
      ongoingCount.value = ongoingLiveLeads.length;

      // 2. & 3. Set todayLeadsResponseModel to only today's leads
      todayLeadsResponseModel = LiveLeadsResponseModel(
        success: true,
        data: todayPickupLeads.toList(),
      );

      // Optional: you can remove the executive logic if not needed
      // if (allLeads.isNotEmpty) { ... }

    } catch (e, stackTrace) {
      debugPrint("Live leads error: $e\n$stackTrace");
      Get.snackbar("Error", "Failed to load live leads");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickLead() async {
    final body = {
      "order_id": orderId.value
    };
    print(" Pick Lead  with data: ${body.toString()}");
    try {
      final response = await ApiService.postWithToken(ApiUrl.pickLead, body, Get.context!);
      print("Pick Lead  response: ${response.toString()}");
      if (response['success'] == true) {
        Get.snackbar(
          'Success',
          response['message'] ?? 'Lead Picked successfully',
        );
        pickList();
        HomeController.to.getDashboard();
        Get.until((route) => route.settings.name == '/pick_leads_screen');
      } else {
        Get.snackbar(
          'Error',
          backgroundColor: AppColors.errorRed,
          'Lead Picked Error',
        );
        throw response['message'] ?? 'Failed to  Pick Lead ';
      }
    } catch (e) {
      print("error..... ${e}");
    }
  }

  Future<void> assignEmployee() async {
    final body = {
      "order_id": orderId.value,
      "employee_id": exeId.value,
    };
    print(" Assign Lead  with data: ${body.toString()}");
    try {
      final response = await ApiService.postWithToken(ApiUrl.assignEmp, body, Get.context!);
      print("Assign Lead  response: ${response.toString()}");
      if (response['success'] == true) {
        Get.snackbar(
          'Success',
          response['message'] ?? 'Employee Assigned successfully',
        );
        liveLeadsList();
      } else {
        Get.snackbar(
          'Error',
          backgroundColor: AppColors.errorRed,
          'Employee Assign Error',
        );
        throw response['message'] ?? 'Failed to  Assign Lead ';
      }
    } catch (e) {
      print("error..... ${e}");
    }
  }

  Future<void> reasonList() async {
    try {
      isLoading.value = true;
      final response = await ApiService.get(ApiUrl.reasonList);
      debugPrint("Response body: $response");
      if (response['success'] == true) {
        cancelLeadsResponseModel = CancelLeadReasonResponseModel.fromJson(response);
        isLoading.value = false;
      } else {
        isLoading.value = false;
        final String errorMessage = response is Map<String, dynamic>
            ? (response['message'] ?? "Failed receive List")
            : "Invalid response from server";
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      debugPrint("List -----  $e in reasonList");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> cancelLead() async {
    final body = {
      "order_id": orderId.value,
      "reason_id": selectedReasonId,
    };
    final response = await ApiService.postWithToken(
      ApiUrl.cancelLead,
      body,
      Get.context!,
    );
    if (response['success'] == true) {
      Get.snackbar(
        "Lead Cancelled",
        "Reason: ${LeadsController.to.selectedReason}",
        backgroundColor: AppColors.errorRed,
        colorText: Colors.white,
        icon: const Icon(
          Icons.check_circle,
          color: Colors.white,
        ),
      );
      HomeController.to.getDashboard();
      Get.offAllNamed('/nav_bar');
    } else {
      Get.snackbar(
        "Error",
        response['message'],
        backgroundColor: AppColors.errorRed,
      );
    }
  }

  Future<void> isSeenALead() async {
    final body = {
      "order_id": orderId.value,
    };
    final response = await ApiService.postWithToken(
      ApiUrl.leadIsSeen,
      body,
      Get.context!,
    );
    if (response['success'] == true) {
      liveLeadsList();
    } else {
      Get.snackbar(
        "Error",
        response['message'],
        backgroundColor: AppColors.errorRed,
      );
    }
  }

  Future<void> confirmLead({
    required String imei1,
    required String imei2,
    required BuildContext context,
  }
      ) async {
    if (imei1.isEmpty) {
      Get.snackbar("Error", "Please enter IMEI NO 1", backgroundColor: AppColors.errorRed.withOpacity(0.7));
      return;
    }
    if (imei2.isEmpty) {
      Get.snackbar("Error", "Please enter IMEI NO 2", backgroundColor: AppColors.errorRed.withOpacity(0.7));
      return;
    }

    final body = {
      "order_id": orderId.value,
      "imei_no_1": imei1.trim(),
      "imei_no_2": imei2.trim(),
    };

    try {
      final response = await ApiService.postWithTokenFiles(
        ApiUrl.confirmLead,
        body,
        Get.context!,
        files: {
          'proof_1': proofDocumentPhoto.value,
          'proof_2': secondProofDocument.value,
        },
      );

      if (response['success'] == true) {
        Get.snackbar("Success", response['message'] ?? "Lead confirmed successfully");

        clearConfirmLeadForm();

        Get.offAllNamed('/nav_bar');           // ← adjust route name
        BottomNavController.to.changeIndex(1);

        await liveLeadsList();                 // refresh after navigation
      } else {
        Get.snackbar(
          "Error",
          response['message'] ?? "Confirmation failed",
          backgroundColor: AppColors.errorRed.withOpacity(0.7),
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: AppColors.errorRed.withOpacity(0.7),
      );
    }
  }

  void clearConfirmLeadForm() {
    proofDocumentPhoto.value = null;
    secondProofDocument.value = null;
  }
}