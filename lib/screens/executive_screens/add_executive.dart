import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oncash_partner/utils/common_import.dart';

class AddExecutive extends StatelessWidget {
  AddExecutive({super.key});

  final GlobalKey<FormState> addExeKey = GlobalKey<FormState>();

  Future<void> _pickImage() async {
    final picker = ImagePicker();

    await showModalBottomSheet(
      context: Get.context!,
      useSafeArea: false,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewPadding.bottom + 16,
            top: 16,
            left: 16,
            right: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: AppSizes.mediumSpacing),

              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Take a photo'),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  final XFile? picked = await picker.pickImage(source: ImageSource.camera);
                  ExecutiveController.to.setExecutiveImage(picked);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from gallery'),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
                  ExecutiveController.to.setExecutiveImage(picked);
                },
              ),

              SizedBox(height: AppSizes.smallSpacing),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: CommonAppBar(
          title: "Add Executive",
          showNotificationWithDot: true,
          showBackButton: true,
        ),
        body: Form(
          key: addExeKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizes.largeVerticalSpacing),

                  // Profile Photo Section
                  Center(
                    child: Stack(
                      children: [
                        Obx(
                              () => CircleAvatar(
                            radius: 60,
                            backgroundColor: AppColors.greyColor.withOpacity(0.2),
                            backgroundImage: ExecutiveController.to.executiveImage.value != null
                                ? FileImage(File(ExecutiveController.to.executiveImage.value!.path))
                                : null,
                            child: ExecutiveController.to.executiveImage.value == null
                                ? const Icon(Icons.person, size: 60)
                                : null,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: _pickImage,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: AppColors.primaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSizes.largeVerticalSpacing),

                  CommonText(
                    "Name",
                    fontSize: AppSizes.titleFont,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyColor,
                  ),
                  SizedBox(height: AppSizes.smallSpacing),
                  CommonTextField(
                    controller: ExecutiveController.to.nameController,
                    fillColor: AppColors.whiteColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
                    hintText: "Enter Name",
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Please enter name';
                      if (RegExp(r'^[0-9]+$').hasMatch(value.trim())) return 'Please enter a valid name';
                      return null;
                    },
                    textStyle: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w400,
                    ),
                    shadowColor: AppColors.shadowColor,
                    elevation: 5,
                    borderRadius: 10.0,
                  ),

                  SizedBox(height: AppSizes.mediumSpacing),

                  CommonText(
                    "Phone Number",
                    fontSize: AppSizes.titleFont,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyColor,
                  ),
                  SizedBox(height: AppSizes.smallSpacing),
                  CommonTextField(
                    controller: ExecutiveController.to.phoneNumberController,
                    fillColor: AppColors.whiteColor,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Please enter mobile number';
                      if (value.length != 10) return 'Mobile number must be 10 digits';
                      return null;
                    },
                    hintText: "Enter Mobile No",
                    textStyle: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w400,
                    ),
                    shadowColor: AppColors.shadowColor,
                    keyboardType: TextInputType.phone,
                    elevation: 5,
                    borderRadius: 10.0,
                  ),

                  SizedBox(height: AppSizes.largeVerticalSpacing * 1.2),

                  CommonButton(
                    onPressed: () {
                      if (addExeKey.currentState!.validate()) {
                        ExecutiveController.to.addExecutive();
                      }
                    },
                    text: "Register",
                    textStyle: TextStyle(
                      fontSize: AppSizes.buttonFont * 1.2,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
                    borderRadius: 12.0,
                    color: AppColors.primaryColor,
                  ),

                  SizedBox(height: AppSizes.largeVerticalSpacing),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}