import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:oncash_partner/utils/common_import.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    final controller = ProfileController.to;
    final picker = ImagePicker();

    Future<void> pickImage(BuildContext context) async {
      final ImageSource? source = await showDialog<ImageSource>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Select Image Source"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, ImageSource.camera),
              child: const Text("Camera"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, ImageSource.gallery),
              child: const Text("Gallery"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
          ],
        ),
      );

      if (source == null) return;

      final XFile? pickedFile = await picker.pickImage(
        source: source,
        imageQuality: 70,
      );

      if (pickedFile != null) {
        controller.userImageUrl.value = pickedFile.path;
        controller.selectedImage.value = pickedFile;
        await controller.updatePhoto();
      }
    }

    Widget _buildDetailRow({
      required IconData icon,
      required String label,
      required String value,
    }) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.smallSpacing / 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.darkGreenColor, size: AppSizes.detailIconSize),
            SizedBox(width: AppSizes.detailSpacing),
            SizedBox(
              width: AppSizes.labelFixedWidth,
              child: Text(
                '$label:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: AppSizes.detailFontSize,
                ),
              ),
            ),
            SizedBox(width: AppSizes.detailSpacing / 2),
            Expanded(
              child: Text(value, style: TextStyle(fontSize: AppSizes.detailFontSize)),
            ),
          ],
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        HomeController.to.getDashboard();
        Get.offAllNamed('/nav_bar');
        return false;
      },
      child: Obx(
            () => Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: CommonAppBar(
            showNotificationWithDot: true,
            showBackButton: true,
            title: "Profile",
            customActions: const [
              SizedBox(width: 20),
              CustomNetworkImage(
                imageUrl: "https://oncash.in/media/partner-app/notification.png",
                height: 30,
                width: 20,
              ),
              SizedBox(width: 20),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: controller.fetchProfile,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: controller.isLoading.value
                  ? Center(
                child: AppCommonLoader(
                  loaderSize: AppSizes.avatarSize * 0.3,
                  loaderColor: AppColors.primaryColor,
                ),
              )
                  : controller.profileResponseModel.value?.data == null
                  ? Center(
                child: AppCommonNoDataFound(
                  height: AppSizes.avatarSize,
                  width: AppSizes.avatarSize,
                ),
              )
                  : Column(
                children: [
                  // Header with overlapping avatar
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: AppSizes.headerHeight,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primaryColor.withOpacity(0.7),
                              AppColors.teritaryGreenColor.withOpacity(0.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      Positioned(
                        top: AppSizes.headerHeight - AppSizes.avatarOverlap,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: AppSizes.avatarBorderWidth,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 12,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Obx(() {
                                    final previewPath = controller.userImageUrl.value;
                                    final serverUrl = controller
                                        .profileResponseModel
                                        .value
                                        ?.data
                                        ?.vendorPhoto ??
                                        '';

                                    if (previewPath.isNotEmpty) {
                                      return Image.file(
                                        File(previewPath),
                                        width: AppSizes.avatarSize,
                                        height: AppSizes.avatarSize,
                                        fit: BoxFit.cover,
                                      );
                                    }

                                    final imageUrl = serverUrl.isNotEmpty && serverUrl.startsWith('http')
                                        ? serverUrl
                                        : 'https://via.placeholder.com/600x600.png?text=Profile';

                                    return Image.network(
                                      imageUrl,
                                      width: AppSizes.avatarSize,
                                      height: AppSizes.avatarSize,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Image.network(
                                        'https://via.placeholder.com/600x600.png?text=Profile',
                                        width: AppSizes.avatarSize,
                                        height: AppSizes.avatarSize,
                                        fit: BoxFit.cover,
                                      ),
                                    );
                                  }),
                                ),
                              ),
                              Positioned(
                                bottom: AppSizes.avatarSize * 0.05,
                                right: AppSizes.avatarSize * 0.05,
                                child: GestureDetector(
                                  onTap: () => pickImage(context),
                                  child: Container(
                                    height: AppSizes.cameraButtonSize,
                                    width: AppSizes.cameraButtonSize,
                                    decoration: const BoxDecoration(
                                      color: AppColors.darkGreenColor,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black26,
                                          blurRadius: 8,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: AppSizes.cameraButtonSize * 0.55,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.avatarOverlap + AppSizes.verticalSpacing),

                  // Centered content
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.screenWidth * 0.04,
                    ),
                    child: SizedBox(
                      width: AppSizes.contentWidth,
                      child: Column(
                        children: [
                          Text(
                            controller.profileResponseModel.value?.data?.name ?? '',
                            style: TextStyle(
                              fontSize: AppSizes.nameFontSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: AppSizes.largeVerticalSpacing),

                          Card(
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(AppSizes.cardPadding),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Shop Details',
                                    style: TextStyle(
                                      fontSize: AppSizes.shopTitleFontSize,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF2C3E50),
                                    ),
                                  ),
                                  const Divider(
                                    thickness: 2,
                                    color: AppColors.dividerGreenColor,
                                  ),
                                  SizedBox(height: AppSizes.verticalSpacing),
                                  _buildDetailRow(
                                    icon: Icons.store,
                                    label: 'Shop Name',
                                    value: controller.profileResponseModel.value?.data?.shopName ?? '-',
                                  ),
                                  _buildDetailRow(
                                    icon: Icons.location_on,
                                    label: 'Location',
                                    value: controller.profileResponseModel.value?.data?.shopAddress ?? '-',
                                  ),
                                  _buildDetailRow(
                                    icon: Icons.phone,
                                    label: 'Contact',
                                    value: controller.profileResponseModel.value?.data?.phoneNo ?? '-',
                                  ),
                                  _buildDetailRow(
                                    icon: Icons.email,
                                    label: 'Email',
                                    value: controller.profileResponseModel.value?.data?.email ?? '-',
                                  ),
                                  _buildDetailRow(
                                    icon: Icons.access_time,
                                    label: 'Business Hours',
                                    value: controller.profileResponseModel.value?.data?.businessHrs ?? '-',
                                  ),
                                  _buildDetailRow(
                                    icon: Icons.build,
                                    label: 'Services',
                                    value: controller.profileResponseModel.value?.data?.services ?? '-',
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: AppSizes.largeVerticalSpacing),

                          Card(
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(AppSizes.cardPadding),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: AppSizes.ratingIconSize,
                                  ),
                                  SizedBox(width: AppSizes.detailSpacing),
                                  Text(
                                    '${controller.rating.value.toStringAsFixed(1)} / 5',
                                    style: TextStyle(
                                      fontSize: AppSizes.ratingFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: AppSizes.largeVerticalSpacing),

                          Center(
                            child: GestureDetector(
                              onTap: () => controller.deleteAcc(),
                              child: Container(
                                width: AppSizes.contentWidth * 0.7,
                                constraints: const BoxConstraints(maxWidth: 320),
                                padding: EdgeInsets.symmetric(
                                  vertical: AppSizes.verticalSpacing,
                                  horizontal: AppSizes.cardPadding,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.lightRed.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.red.withOpacity(0.12),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.delete_outline,
                                      color: Colors.redAccent,
                                      size: AppSizes.detailIconSize * 1.1,
                                    ),
                                    SizedBox(width: AppSizes.detailSpacing),
                                    Text(
                                      "Delete Account",
                                      style: TextStyle(
                                        fontSize: AppSizes.detailFontSize.clamp(14.0, 18.0),
                                        fontWeight: FontWeight.w500,
                                        color: Colors.redAccent.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: AppSizes.largeVerticalSpacing * 1.5),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}