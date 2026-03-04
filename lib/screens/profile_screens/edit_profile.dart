// import 'package:oncash_partner/utils/common_import.dart';
//
//
// class EditProfileScreen extends StatelessWidget {
//   const EditProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = ProfileController.to;
//     final size = MediaQuery.of(context).size;
//     final double screenWidth = size.width;
//     final double screenHeight = size.height;
//
//     final ImagePicker picker = ImagePicker();
//
//     // Function to pick image
//     Future<void> pickImage() async {
//       final XFile? pickedFile = await picker.pickImage(
//         source: ImageSource.gallery, // Change to .camera for camera
//         imageQuality: 70,
//       );
//
//       if (pickedFile != null) {
//         controller.userImageUrl.value = pickedFile.path; // Local path for display
//         controller.isImageUpdated.value = true; // Flag to know image was changed
//         controller.selectedImagePath = pickedFile.path; // Store path for upload later
//       }
//     }
//
//     return Scaffold(
//       backgroundColor: AppColors.screenBg,
//       appBar: CommonAppBar(
//         showBackButton: true,
//         title: "Edit Profile",
//         showNotificationWithDot: false,
//       ),
//       body: Obx(() => Form(
//         key: controller.formKey,
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(screenWidth * 0.05),
//           child: Column(
//             children: [
//               // Profile Image with Edit Button
//               Center(
//                 child: Stack(
//                   children: [
//                     ClipOval(
//                       child: controller.userImageUrl.value.startsWith('http')
//                           ? Image.network(
//                         controller.userImageUrl.value,
//                         width: screenWidth * 0.35,
//                         height: screenWidth * 0.35,
//                         fit: BoxFit.cover,
//                         errorBuilder: (_, __, ___) => Container(
//                           color: Colors.grey[300],
//                           child: const Icon(Icons.person, size: 60, color: Colors.white),
//                         ),
//                       )
//                           : controller.userImageUrl.value.isNotEmpty
//                           ? Image.file(
//                         File(controller.userImageUrl.value),
//                         width: screenWidth * 0.35,
//                         height: screenWidth * 0.35,
//                         fit: BoxFit.cover,
//                       )
//                           : Container(
//                         width: screenWidth * 0.35,
//                         height: screenWidth * 0.35,
//                         color: Colors.grey[300],
//                         child: const Icon(Icons.person, size: 60, color: Colors.white),
//                       ),
//                     ),
//                     Positioned(
//                       bottom: 0,
//                       right: 0,
//                       child: GestureDetector(
//                         onTap: pickImage,
//                         child: Container(
//                           height: 40,
//                           width: 40,
//                           decoration: const BoxDecoration(
//                             color: AppColors.darkGreenColor,
//                             shape: BoxShape.circle,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black26,
//                                 blurRadius: 6,
//                                 offset: Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: const Icon(
//                             Icons.camera_alt,
//                             color: Colors.white,
//                             size: 20,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.04),
//
//               // Personal Info
//               _buildSectionTitle("Personal Information", screenWidth),
//               CommonTextField(
//                 controller: controller.nameController,
//                 hintText: "Full Name",
//                 prefixIcon: const Icon(Icons.person_outline),
//                 validator: (value) => value!.trim().isEmpty ? "Name is required" : null,
//                 elevation: 2,
//               ),
//               SizedBox(height: 16),
//               CommonTextField(
//                 controller: controller.roleController,
//                 hintText: "Role",
//                 prefixIcon: const Icon(Icons.work_outline),
//                 elevation: 2,
//               ),
//               SizedBox(height: 24),
//
//               // About Section
//               _buildSectionTitle("About", screenWidth),
//               CommonTextField(
//                 controller: controller.aboutController,
//                 hintText: "Write about yourself",
//                 prefixIcon: const Icon(Icons.info_outline),
//                 maxLines: 6,
//                 minLines: 4,
//                 keyboardType: TextInputType.multiline,
//                 elevation: 2,
//                 validator: (value) => value!.trim().length < 20 ? "About should be at least 20 characters" : null,
//               ),
//               SizedBox(height: 24),
//
//               // Shop Details
//               _buildSectionTitle("Shop Details", screenWidth),
//               CommonTextField(
//                 controller: controller.shopNameController,
//                 hintText: "Shop Name",
//                 prefixIcon: const Icon(Icons.store),
//                 validator: (value) => value!.trim().isEmpty ? "Shop name required" : null,
//                 elevation: 2,
//               ),
//               SizedBox(height: 16),
//               CommonTextField(
//                 controller: controller.locationController,
//                 hintText: "Location",
//                 prefixIcon: const Icon(Icons.location_on),
//                 elevation: 2,
//               ),
//               SizedBox(height: 16),
//
//               // Contact with OTP
//               _buildEditableWithOtp(
//                 controller: controller.contactController,
//                 label: "Contact Number",
//                 prefixIcon: const Icon(Icons.phone),
//                 fieldType: 'contact',
//                 keyboardType: TextInputType.phone,
//                 currentValue: controller.contact.value,
//                 screenWidth: screenWidth,
//                 inputFormatters: [
//                   FilteringTextInputFormatter.digitsOnly,
//                   LengthLimitingTextInputFormatter(10),
//                 ],
//               ),
//               SizedBox(height: 16),
//
//               // Email with OTP
//               _buildEditableWithOtp(
//                 controller: controller.emailController,
//                 label: "Email Address",
//                 prefixIcon: const Icon(Icons.email),
//                 fieldType: 'email',
//                 currentValue: controller.email.value,
//                 screenWidth: screenWidth,
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               SizedBox(height: 16),
//
//               CommonTextField(
//                 controller: controller.businessHoursController,
//                 hintText: "Business Hours",
//                 prefixIcon: const Icon(Icons.access_time),
//                 elevation: 2,
//               ),
//               SizedBox(height: 16),
//               CommonTextField(
//                 controller: controller.servicesController,
//                 hintText: "Services Offered",
//                 prefixIcon: const Icon(Icons.build),
//                 maxLines: 3,
//                 elevation: 2,
//               ),
//               SizedBox(height: screenHeight * 0.05),
//
//               // Save Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: controller.isLoading.value ? null : controller.saveProfile,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primaryColor,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   ),
//                   child: controller.isLoading.value
//                       ? const CircularProgressIndicator(color: Colors.white)
//                       : const Text("Save Changes", style: TextStyle(fontSize: 18, color: Colors.white)),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.03),
//             ],
//           ),
//         ),
//       )),
//     );
//   }
//
//   Widget _buildSectionTitle(String title, double screenWidth) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         title,
//         style: TextStyle(fontSize: screenWidth * 0.055, fontWeight: FontWeight.bold, color: AppColors.darkGreenColor),
//       ),
//     );
//   }
//
//   // Keep your existing _buildEditableWithOtp method (with compact Verify button)
//   Widget _buildEditableWithOtp({
//     required TextEditingController controller,
//     required String label,
//     required Widget prefixIcon,
//     required String fieldType,
//     required String currentValue,
//     required double screenWidth,
//     List<TextInputFormatter>? inputFormatters,
//     TextInputType? keyboardType,
//   }) {
//     final profileController = ProfileController.to;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Obx(() {
//           final bool hasChanged = controller.text.trim() != currentValue;
//           final bool showVerify = hasChanged &&
//               !profileController.otpSent.value &&
//               profileController.verifyingField.value != fieldType;
//
//           return CommonTextField(
//             controller: controller,
//             hintText: label,
//             elevation: 2,
//             prefixIcon: prefixIcon,
//             keyboardType: keyboardType,
//             inputFormatters: inputFormatters,
//             enabled: !profileController.otpSent.value || profileController.verifyingField.value != fieldType,
//             suffixIcon: showVerify
//                 ? Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SizedBox(
//                 height: 20,
//                 width: 60,
//                 child: TextButton(
//                   onPressed: profileController.isLoading.value
//                       ? null
//                       : () => profileController.sendOtp(fieldType),
//                   style: TextButton.styleFrom(
//                     padding: EdgeInsets.zero,
//                     backgroundColor: AppColors.primaryColor,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                   ),
//                   child: profileController.isLoading.value && profileController.verifyingField.value == fieldType
//                       ? const SizedBox(
//                     width: 14,
//                     height: 14,
//                     child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
//                   )
//                       : const Text("Verify", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
//                 ),
//               ),
//             )
//                 : null,
//             validator: (value) {
//               if (value == null || value.trim().isEmpty) return "$label is required";
//               if (fieldType == 'email' && !GetUtils.isEmail(value.trim())) return "Invalid email";
//               if (fieldType == 'contact' && value.trim().length != 10) return "Contact must be 10 digits";
//               return null;
//             },
//           );
//         }),
//
//         Obx(() => profileController.otpSent.value && profileController.verifyingField.value == fieldType
//             ? Padding(
//           padding: const EdgeInsets.only(top: 12),
//           child: Row(
//             children: [
//               Expanded(
//                 child: CommonTextField(
//                   controller: profileController.otpController,
//                   hintText: "Enter OTP",
//                   keyboardType: TextInputType.number,
//                   inputFormatters: [
//                     FilteringTextInputFormatter.digitsOnly,
//                     LengthLimitingTextInputFormatter(6),
//                   ],
//                   elevation: 2,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               ElevatedButton(
//                 onPressed: profileController.isLoading.value
//                     ? null
//                     : () {
//                   if (profileController.verifyOtp(profileController.otpController.text)) {
//                     profileController.otpSent.value = false;
//                     profileController.verifyingField.value = '';
//                     profileController.otpController.clear();
//                     Get.snackbar('Success', '$label verified successfully!',
//                     );
//                   } else {
//                     Get.snackbar('Error', 'Invalid OTP. Please try again.',
//                         backgroundColor: AppColors.errorRed
//                         );
//                   }
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.primaryColor,
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 ),
//                 child: const Text("Submit", style: TextStyle(fontSize: 14, color: Colors.white)),
//               ),
//             ],
//           ),
//         )
//             : const SizedBox.shrink()),
//       ],
//     );
//   }
// }