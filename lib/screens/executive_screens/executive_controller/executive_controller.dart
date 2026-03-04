import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oncash_partner/models/executive_list_response_model.dart';
import 'package:oncash_partner/utils/common_import.dart';

class Executive {
  String name;
  String phone;
  XFile? image;

  Executive({
    required this.name,
    required this.phone,
    this.image,
  });

  // Optional: for debugging or copying
  Executive copyWith({String? name, String? phone, XFile? image}) {
    return Executive(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      image: image ?? this.image,
    );
  }
}

class ExecutiveController extends GetxController {
  // Singleton access
  static ExecutiveController get to => Get.put(ExecutiveController());

  // Form key for validation (shared between add/edit)



  // Text controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  // Observable selected image
  Rx<XFile?> executiveImage = Rx<XFile?>(null);   // picked image
  RxString editImageUrl = ''.obs;
  RxInt editId = 0.obs;

  // List of all executives
  var executives = <Executive>[].obs;


  ExecutiveResponseModel  executiveResponseModel = ExecutiveResponseModel();
  RxBool  isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Load sample data or from API/storage
   executiveList();
  }

  // Set image from picker
  void setExecutiveImage(XFile? image) {
    executiveImage.value = image;
  }

  // Clear image
  void clearExecutiveImage() {
    executiveImage.value = null;
  }

  // Clear all form fields
  void clearAllFields() {
    nameController.clear();
    phoneNumberController.clear();
    executiveImage.value = null;
  }

  void prepareForEdit(String name, String phoneNo, String? imagePath,  id) {
    nameController.text = name;
    phoneNumberController.text = phoneNo;
    editId.value = id;

    executiveImage.value = null; // reset picked image

    if (imagePath != null && imagePath.isNotEmpty) {
      editImageUrl.value = imagePath; // store URL
    } else {
      editImageUrl.value = '';
    }
  }

  deleteEmp(id){
    editId.value = id;
    ExecutiveController.to.deleteExecutive(
        editId.value
    );
  }


  Future<void> executiveList() async {
    try {
      isLoading.value = true;
      final response = await ApiService.getWithToken(ApiUrl.executiveList);
      debugPrint("Response body: $response");
      if (response['success'] == true) {
        print("Success");
        executiveResponseModel = ExecutiveResponseModel.fromJson(response);
        print("Exceutive response Model ${executiveResponseModel.data?.length}");
        isLoading.value = false;
      } else {
        final String errorMessage =
             (response['message'] ?? "Failed receive List");
        Get.snackbar("Error", response['message']);
      }
    } catch (e) {
      debugPrint("List -----  $e");
    
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addExecutive() async {
    final body = {
      "name": nameController.text.trim(),
      "phone_no": phoneNumberController.text.trim(),
    };

    final response = await ApiService.postWithToken(
      ApiUrl.addExecutive,
      body,
      Get.context!,
      file: executiveImage.value, // ✅ XFile?
    );

    if (response['success'] == true) {
      Get.snackbar("Success", response['message']);
      executiveList();
      clearAllFields();
      Get.back();
      Get.toNamed("/executive_list");

    } else {
      Get.snackbar(
        "Error",
        response['message'],
        backgroundColor: AppColors.lightRed,
      );
    }
  }
  Future<void> updateExecutive() async {
    final body = {
      "name": nameController.text.trim(),
      "phone_no": phoneNumberController.text.trim(),
      "employee_id": editId.value.toString(),
    };

    final response = await ApiService.postWithToken(
      ApiUrl.updateExecutive,
      body,
      Get.context!,
      file: executiveImage.value, // ✅ XFile?
    );

    if (response['success'] == true) {
      Get.snackbar("Success", response['message']);
      executiveList();
   Get.toNamed('/executive_list');
      Get.snackbar(
        "Updated",
        "Executive updated successfully",
      );
      clearAllFields();
    } else {
      Get.snackbar(
        "Error",
        response['message'],
        backgroundColor: AppColors.lightRed,
      );
    }
  }
  Future<void> deleteExecutive(int id ) async {
    final body = {
      "employee_id": editId.value.toString(),
    };

    final response = await ApiService.postWithToken(
      ApiUrl.deleteExecutive,
      body,
      Get.context!,
    );

    if (response['success'] == true) {
      Get.snackbar("Success", response['message']);
      executiveList();
      Get.toNamed('/executive_list');
      Get.snackbar(
        "Updated",
        "Executive updated successfully",
      );
      clearAllFields();
    } else {
      Get.snackbar(
        "Error",
        response['message'],
        backgroundColor: AppColors.lightRed,
      );
    }
  }


  @override
  void onClose() {
    super.onClose();
  }
}