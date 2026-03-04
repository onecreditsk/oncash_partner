import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oncash_partner/utils/common_import.dart';
import 'package:url_launcher/url_launcher.dart';

class ExecutiveList extends StatelessWidget {
  const ExecutiveList({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    return Scaffold(
      floatingActionButton: _floatActButton(),
      backgroundColor: AppColors.whiteColor,
      appBar: CommonAppBar(
        title: "Executive List",
        showNotificationWithDot: true,
        showBackButton: true,
      ),
      body: Obx(() {
        final responseModel = ExecutiveController.to.executiveResponseModel;
        final data = responseModel?.data;

        if (ExecutiveController.to.isLoading.value) {
          return const Center(
            child: AppCommonLoader(
              loaderSize: 40,
              loaderColor: AppColors.primaryColor,
            ),
          );
        }

        if (data == null || data.isEmpty) {
          return const Center(
            child: Text("No executives found", style: TextStyle(fontSize: 16)),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.separated(
            itemCount: data.length,
            separatorBuilder: (_, __) => SizedBox(height: AppSizes.smallSpacing),
            itemBuilder: (context, index) {
              final executive = data[index];

              return Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.screenBg,
                      backgroundImage: (executive.image != null &&
                          executive.image!.isNotEmpty &&
                          !executive.image!.startsWith('http'))
                          ? FileImage(File(executive.image!))
                          : null,
                      child: (executive.image != null &&
                          executive.image!.isNotEmpty &&
                          executive.image!.startsWith('http'))
                          ? ClipOval(
                        child: CustomNetworkImage(
                          imageUrl: executive.image!,
                          height: 40,
                          width: 40,
                          fit: BoxFit.cover,
                        ),
                      )
                          : (executive.image == null || executive.image!.isEmpty)
                          ? const CustomNetworkImage(
                        imageUrl: "https://oncash.in/media/partner-app/businessman.png",
                        height: 40,
                        width: 40,
                        fit: BoxFit.cover,
                      )
                          : null,
                    ),
                    title: CommonText(
                      executive.name ?? 'Unknown',
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackColor,
                      fontSize: AppSizes.titleFont,
                    ),
                    subtitle: CommonText(
                      executive.phoneNo ?? '',
                      fontWeight: FontWeight.w400,
                      color: AppColors.textGrey,
                      fontSize: AppSizes.smallTextFont,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () async {
                            final phone = executive.phoneNo;
                            if (phone != null && phone.isNotEmpty) {
                              final Uri phoneUri = Uri(scheme: 'tel', path: '+91$phone');
                              if (await canLaunchUrl(phoneUri)) {
                                await launchUrl(phoneUri);
                              }
                            }
                          },
                          child: const Icon(
                            Icons.phone_in_talk_sharp,
                            color: AppColors.greenVariant1Color,
                          ),
                        ),
                        SizedBox(width: AppSizes.mediumSpacing),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert, color: AppColors.textGrey),
                          itemBuilder: (context) => [
                            const PopupMenuItem(value: 'edit', child: Text('Edit')),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                          onSelected: (value) {
                            if (value == 'edit') {
                              ExecutiveController.to.prepareForEdit(
                                executive.name ?? '',
                                executive.phoneNo ?? '',
                                executive.image,
                                executive.id,
                              );
                              Get.toNamed('/edit_executive');
                            } else if (value == 'delete') {
                              Get.dialog(
                                AlertDialog(
                                  title: const Text("Confirm Delete"),
                                  content: Text("Delete ${executive.name ?? 'this executive'}?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Get.back(),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        ExecutiveController.to.deleteEmp(executive.id);
                                        Get.back();
                                      },
                                      child: const Text("Delete", style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  Widget _floatActButton() {
    return InkWell(
      onTap: () {
        ExecutiveController.to.clearAllFields();
        Get.offNamed('/add_executive_list');
      },
      child: Container(
        width: 70,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.teritaryGreenColor,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 1,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomNetworkImage(
                imageUrl: "https://oncash.in/media/partner-app/businessman.png",
                height: 20,
                width: 20,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 4),
              Icon(Icons.add, color: AppColors.blackColor, size: 25),
            ],
          ),
        ),
      ),
    );
  }
}