import 'package:flutter/cupertino.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:oncash_partner/models/live_leads_response_model.dart';
import 'package:oncash_partner/utils/common_import.dart';

class LeadsScreen extends StatelessWidget {
  const LeadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        HomeController.to.getDashboard();
        await Get.offAllNamed('/nav_bar');
      },
      child: Obx(
            () => Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: CommonAppBar(
            title: "Live Leads",
            leadsCount: LeadsController.to.liveLeadsResponseModel.data?.length ?? 0,
            showNotificationWithDot: true,
            leadsTitle: "In Progress",
            showBackButton: true,
            toHome: true,
          ),
          body: LeadsController.to.isLoading.value
              ? Center(
            child: AppCommonLoader(
              loaderSize: 50,
              loaderColor: AppColors.primaryColor,
            ),
          )
              : Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                SizedBox(height: AppSizes.smallSpacing),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(40.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 8.0,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildTab(
                            title: "In Progress (${LeadsController.to.ongoingCount})",
                            tab: LeadTab.all,
                          ),
                        ),
                        Expanded(
                          child: _buildTab(
                            title: "Today's pickup (${LeadsController.to.todayPickupCount})",
                            tab: LeadTab.today,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.smallSpacing),
                Expanded(child: showList(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab({required String title, required LeadTab tab}) {
    final bool isSelected = LeadsController.to.selectedTab.value == tab;

    return InkWell(
      borderRadius: BorderRadius.circular(4.0),
      onTap: () {
        LeadsController.to.selectedTab.value = tab;
        if (tab == LeadTab.today) {
          LeadsController.to.getTodayLeads();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.tabBarColor : Colors.transparent,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Center(
          child: CommonText(
            title,
            fontWeight: FontWeight.w500,
            color: isSelected ? AppColors.whiteColor : AppColors.textGrey,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget showList(BuildContext context) {
    final controller = LeadsController.to;

    return Obx(() {
      final RxList<LiveData> activeList = controller.selectedTab.value == LeadTab.today
          ? controller.todayPickupLeads
          : controller.ongoingLiveLeads;

      final leads = activeList.toList();

      if (leads.isEmpty) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          child: AppCommonNoDataFound(
            height: AppSizes.effectiveHeight * 0.30,
            width: AppSizes.screenWidth * 0.5,
            withText: true,
          ),
        );
      }

      return RefreshIndicator(
        key: ValueKey(controller.selectedTab.value),
        notificationPredicate: (notification) => notification.depth == 0,
        onRefresh: () async {
          await controller.liveLeadsList();
          if (controller.selectedTab.value == LeadTab.today) {
            controller.getTodayLeads();
          }
          await Future.delayed(const Duration(milliseconds: 400));
        },
        child: ListView.separated(
          shrinkWrap: true,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: AppSizes.effectiveHeight * 0.07),
          itemCount: leads.length,
          itemBuilder: (context, index) {
            final data = leads[index];
            return Slidable(
              endActionPane: ActionPane(
                motion: const ScrollMotion(),
                children: [
                  Obx(() {
                    return Row(
                      children: [
                        const SizedBox(width: 20),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 10,
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: AppSizes.screenWidth * 0.01),
                              InkWell(
                                onTap: () {
                                  LeadsController.to.selectedMobNo.value = data.phoneNo ?? '';
                                },
                                child: Container(
                                  height: AppSizes.screenWidth * 0.1,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: LeadsController.to.selectedMobNo.value == data.phoneNo
                                        ? AppColors.primaryColor
                                        : AppColors.lightGreyColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                                    child: Text(
                                      (data.phoneNo != null && data.phoneNo!.isNotEmpty)
                                          ? "Mob 1 : ${data.phoneNo}"
                                          : "Mob 1 : -",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.whiteColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: AppSizes.screenWidth * 0.01),
                              InkWell(
                                onTap: () {
                                  LeadsController.to.selectedMobNo.value = data.alternatePhone ?? '';
                                },
                                child: Container(
                                  height: AppSizes.screenWidth * 0.09,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: LeadsController.to.selectedMobNo.value == data.alternatePhone
                                        ? AppColors.primaryColor
                                        : AppColors.lightGreyColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                                    child: Text(
                                      (data.alternatePhone != null && data.alternatePhone!.isNotEmpty)
                                          ? "Mob 2 : ${data.alternatePhone}"
                                          : "Mob 2 : -",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.whiteColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () => launchUrl(
                                      Uri.parse("tel:+91${LeadsController.to.selectedMobNo.value}"),
                                    ),
                                    child: const Image(
                                      height: 30,
                                      image: AssetImage("assets/images/call.png"),
                                    ),
                                  ),
                                  SizedBox(width: AppSizes.screenWidth * 0.02),
                                  InkWell(
                                    onTap: () {
                                      launchUrl(
                                        Uri.parse(
                                          "https://wa.me/+91${LeadsController.to.selectedMobNo.value}"
                                              "?body=Hello ${data.user?.name}. This is OnCash,\n"
                                              "would you like to sell ${data.model?.title} with us?",
                                        ),
                                      );
                                    },
                                    child: const Image(
                                      height: 30,
                                      image: AssetImage("assets/images/whatsapp.png"),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
              child: LeadsListItem(
                toAssign: data.employee?.empName == "" || data.employee?.empName == null,
                price: "₹${data.price ?? ''}",
                capacity: data.itemName?.capacity ?? '',
                isRescheduled: false,
                color: data.isSeen == 0 ? AppColors.containerBgGreenColor : AppColors.whiteColor,
                productName: data.model?.title ?? '',
                customerName: data.user?.name ?? '',
                leadId: data.orderId ?? '',
                onCall: () async {
                  final phone = data.phoneNo;
                  if (phone == null || phone.isEmpty) return;
                  final Uri phoneUri = Uri.parse('tel:+91$phone');
                  try {
                    await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
                  } catch (e) {
                    Get.snackbar("Error", "Unable to make phone call");
                  }
                },
                location: data.city ?? '',
                timing: "${data.shipping?.pickupDate ?? ''} (${data.shipping?.pickupTime ?? ''})",
                productImageUrl: data.model?.modelImg ?? '',
                assignedPerson: data.employee?.empName ?? '',
                assignExe: () => _showBottomSheet(context, data.orderId ?? ""),
                reschedule: () => showRescheduleSheet(
                  orderId: data.orderId ?? "",
                  deviceName: data.model?.title ?? '',
                  context: context,
                ),
                onTap: () {
                  controller.orderId.value = data.orderId ?? "";
                  controller.isSeenALead();
                  LeadsController.to.detailIndex.value = index;
                  Get.to(() => LeadsDetailView());
                },
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: AppSizes.smallSpacing),
        ),
      );
    });
  }

  void _showBottomSheet(BuildContext context, String orderId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      builder: (BuildContext context) {
        final execData = ExecutiveController.to.executiveResponseModel.data ?? [];
        LeadsController.to.orderId.value = orderId;

        List<Map<String, String>> executiveList = [];
        for (var element in execData) {
          executiveList.add({
            'id': element.id?.toString() ?? '',
            'name': element.name ?? 'Unknown',
          });
        }

        if (executiveList.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Center(
                  child: CommonText(
                    "Assign Executive",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                const CommonText("No executives available"),
                const SizedBox(height: 30),
                Center(
                  child: CommonButton(
                    text: "Close",
                    onPressed: () => Get.back(),
                  ),
                ),
              ],
            ),
          );
        }

        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            String? selectedExeId = LeadsController.to.exeId.value.isEmpty
                ? null
                : LeadsController.to.exeId.value;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: CommonText(
                      "Assign Executive",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const CommonText("Select Executive"),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: selectedExeId,
                    hint: const Text("Choose an executive"),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    items: executiveList.map((map) {
                      return DropdownMenuItem<String>(
                        value: map['id'],
                        child: Text(map['name']!),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedExeId = newValue;
                      });
                      LeadsController.to.exeId.value = newValue ?? '';
                    },
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: CommonButton(
                      foregroundColor: AppColors.whiteColor,
                      color: AppColors.primaryColor,
                      text: "Save",
                      onPressed: () async {
                        final selectedId = LeadsController.to.exeId.value;
                        if (selectedId.isEmpty) {
                          Get.snackbar("Error", "Please select an executive");
                          return;
                        }
                        await LeadsController.to.assignEmployee();
                        Get.back();
                        LeadsController.to.liveLeadsList();
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void showRescheduleSheet({
    required BuildContext context,
    required String orderId,
    required String deviceName,
  }) {
    LeadsController.to.orderId.value = orderId;
    LeadsController.to.selectedRescheduleDate.value = DateTime.now().add(const Duration(days: 1));
    LeadsController.to.selectedTimeSlotIndex.value = -1;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        AppSizes.init(context);

        return Container(
          decoration: const BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(AppSizes.screenWidth * 0.04),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonText(
                          "Reschedule Pickup",
                          fontSize: AppSizes.titleFont,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackColor,
                        ),
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            CupertinoIcons.xmark_seal,
                            size: AppSizes.screenWidth * 0.08,
                            color: AppColors.textGrey,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSizes.mediumSpacing),

                    CommonText(
                      "Device",
                      fontSize: AppSizes.titleFont,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor,
                    ),
                    SizedBox(height: AppSizes.smallSpacing / 2),
                    CommonText(
                      deviceName,
                      fontSize: AppSizes.largeNumberFont,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                    SizedBox(height: AppSizes.mediumSpacing),

                    CommonText(
                      "Choose Pickup Date",
                      fontSize: AppSizes.titleFont,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackColor,
                    ),
                    SizedBox(height: AppSizes.smallSpacing),
                    GestureDetector(
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: LeadsController.to.selectedRescheduleDate.value,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 60)),
                        );
                        if (picked != null) {
                          LeadsController.to.selectedRescheduleDate.value = picked;
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.screenWidth * 0.04,
                          vertical: AppSizes.effectiveHeight * 0.022,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(color: AppColors.textGrey.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(
                                  () => CommonText(
                                DateFormat('EEEE, MMM d, yyyy').format(
                                  LeadsController.to.selectedRescheduleDate.value,
                                ),
                                fontSize: AppSizes.titleFont,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackColor,
                              ),
                            ),
                            Icon(
                              Icons.calendar_today,
                              color: AppColors.primaryColor,
                              size: AppSizes.screenWidth * 0.07,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: AppSizes.mediumSpacing),

                    CommonText(
                      "Choose Time Slot",
                      fontSize: AppSizes.titleFont,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor,
                    ),
                    SizedBox(height: AppSizes.smallSpacing),
                    Obx(
                          () => Wrap(
                        spacing: AppSizes.screenWidth * 0.03,
                        runSpacing: AppSizes.screenWidth * 0.03,
                        alignment: WrapAlignment.start,
                        children: LeadsController.to.availableTimeSlots.asMap().entries.map((entry) {
                          final int index = entry.key;
                          final String slot = entry.value;
                          final bool isSelected = LeadsController.to.selectedTimeSlotIndex.value == index;

                          return GestureDetector(
                            onTap: () {
                              LeadsController.to.selectedTimeSlotIndex.value = index;
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSizes.screenWidth * 0.06,
                                vertical: AppSizes.effectiveHeight * 0.015,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.primaryColor : AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(30.0),
                                border: Border.all(
                                  color: isSelected ? AppColors.primaryColor : AppColors.textGrey.withOpacity(0.3),
                                ),
                              ),
                              child: CommonText(
                                slot,
                                fontSize: AppSizes.titleFont,
                                fontWeight: FontWeight.w500,
                                color: isSelected ? AppColors.whiteColor : AppColors.blackColor,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: AppSizes.mediumSpacing),
                    SizedBox(
                      width: double.infinity,
                      height: AppSizes.buttonHeight,
                      child: LeadsController.to.isLoading.value
                          ? AppCommonLoader(
                        loaderSize: 12,
                        loaderColor: AppColors.whiteColor,
                      )
                          : CommonButton(
                        text: "Reschedule",
                        onPressed: LeadsController.to.rescheduleOrder,
                        color: AppColors.primaryColor,
                        foregroundColor: AppColors.whiteColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}