import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oncash_partner/utils/common_import.dart';

class PickLeadsScreen extends StatelessWidget {
  const PickLeadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    void showPickConfirmationDialog(String? orderId) {
      if (orderId == null || orderId.isEmpty) return;

      showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: const Text("Confirm Pick Lead"),
            content: const Text("Are you sure you want to pick this lead?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  LeadsController.to.orderId.value = orderId;
                  Navigator.of(dialogContext).pop();
                  LeadsController.to.pickLead();
                },
                style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
                child: const Text("Pick"),
              ),
            ],
          );
        },
      );
    }

    Future<void> doRefresh() async {
      await LeadsController.to.pickList();
      await Future.delayed(const Duration(milliseconds: 400));
    }

    return Obx(() {
      final dataList = LeadsController.to.pickLeadsResponseModel.data ?? [];
      final isLoading = LeadsController.to.isLoading.value;

      return RefreshIndicator(
        key: const ValueKey('pick_leads_refresh'),
        notificationPredicate: (notification) => notification.depth == 0,
        onRefresh: doRefresh,
        child: Scaffold(
          appBar: CommonAppBar(
            showBackButton: true,
            title: "Pick Leads",
            showNotificationWithDot: true,
            leadsCount: dataList.length,
            leadsTitle: "Total Leads",
          ),
          body: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: AppSizes.effectiveHeight,
              child: isLoading
                  ? Center(
                child: AppCommonLoader(
                  loaderSize: AppSizes.largeNumberFont,
                  loaderColor: AppColors.primaryColor,
                ),
              )
                  : dataList.isEmpty
                  ? Center(
                child: AppCommonNoDataFound(
                  height: AppSizes.effectiveHeight * 0.35,
                  width: AppSizes.screenWidth * 0.6,
                  withText: true,
                ),
              )
                  : Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.screenWidth * 0.03,
                ),
                child: Column(
                  children: [
                    SizedBox(height: AppSizes.mediumSpacing),

                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: dataList.length,
                      itemBuilder: (context, index) {
                        final data = dataList[index];
                        return LeadsListItem(
                          toAssign: false,
                          price: "₹${data.price ?? ''}",
                          capacity: data.capacity ?? '',
                          isRescheduled: false,
                          onTap: () {},
                          toShowRow: false,
                          color: AppColors.whiteColor,
                          productName: data.model?.title ?? '',
                          customerName: data.user?.name ?? '',
                          leadId: data.orderId ?? '',
                          location: data.city ?? '',
                          timing:
                          "${data.shipping?.pickupDate ?? ''} ${data.shipping?.pickupTime ?? ''}",
                          productImageUrl: data.model?.modelImg ?? '',
                          assignedPerson: "",
                          extraWidget: Column(
                            children: [
                              Container(
                                color: AppColors.teritaryGreenColor,
                                height: 1.2,
                              ),
                              SizedBox(height: AppSizes.smallSpacing),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(() => PickDetails(index: index)),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryColor,
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: AppSizes.screenWidth * 0.08,
                                            vertical: AppSizes.effectiveHeight * 0.012,
                                          ),
                                          child: Center(
                                            child: CommonText(
                                              "View Details",
                                              color: AppColors.whiteColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: AppSizes.screenWidth * 0.04),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => showPickConfirmationDialog(data.orderId),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryColor,
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: AppSizes.screenWidth * 0.08,
                                            vertical: AppSizes.effectiveHeight * 0.012,
                                          ),
                                          child: Center(
                                            child: CommonText(
                                              "Pick",
                                              color: AppColors.whiteColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const SizedBox(height: 15),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}