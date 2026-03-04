import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:oncash_partner/utils/common_import.dart';
import 'package:url_launcher/url_launcher.dart';

class LeadsDetailView extends StatefulWidget {
  const LeadsDetailView({super.key});

  @override
  State<LeadsDetailView> createState() => _LeadsDetailViewState();
}

class _LeadsDetailViewState extends State<LeadsDetailView>
    with TickerProviderStateMixin {
  bool _isAddressExpanded = false;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  @override
  void initState() {
    super.initState();
    LeadsController.to.currentStep.value = 0;
  }

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    final data = LeadsController.to.selectedTab.value == LeadTab.today
        ? LeadsController.to.todayPickupLeads[LeadsController.to.detailIndex.value]
        : LeadsController.to.ongoingLiveLeads[LeadsController.to.detailIndex.value];

    return SafeArea(
      top: false,
      child: Scaffold(
        bottomNavigationBar: _bottomNavBar(LeadsController.to, context),
        backgroundColor: AppColors.whiteColor,
        appBar: CommonAppBar(
          title: "Live Leads",
          showNotificationWithDot: true,
          showBackButton: true,
        ),
        body: Obx(() {
          final ctrl = LeadsController.to;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizes.smallSpacing),

                  Slidable(
                    endActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      children: [
                        Obx(() {
                          return Row(
                            children: [
                              SizedBox(width: AppSizes.screenWidth * 0.05),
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
                                    SizedBox(height: AppSizes.mediumSpacing),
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
                    child: Container(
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
                      child: LeadsListItem(
                        toAssign: false,
                        capacity: data?.itemName?.capacity ?? '',
                        price: "₹${data?.price ?? ''}",
                        isRescheduled: false,
                        color: data?.isSeen == 0 ? AppColors.containerBgGreenColor : AppColors.whiteColor,
                        productName: data?.model?.title ?? '',
                        customerName: data?.user?.name ?? '',
                        leadId: data?.orderId ?? '',
                        location: data?.city ?? '',
                        toShowRow: false,
                        timing: "${data?.shipping?.pickupDate} ${data?.shipping?.pickupTime}",
                        productImageUrl: data?.model?.modelImg ?? '',
                        assignedPerson: data?.employee?.empName ?? '',
                        extraWidget: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SizedBox(width: AppSizes.screenWidth * 0.02),
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.teritaryGreenColor,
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
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                                      child: data?.employee?.empName == ''
                                          ? Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CustomNetworkImage(
                                            imageUrl: "https://oncash.in/media/partner-app/businessman.png",
                                            height: AppSizes.buttonFont * 1.5,
                                            width: AppSizes.buttonFont * 1.5,
                                            fit: BoxFit.cover,
                                          ),
                                          SizedBox(width: AppSizes.smallSpacing / 2),
                                          CommonText(
                                            data?.employee?.empName ?? '---',
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.blackColor,
                                            fontSize: AppSizes.buttonFont,
                                          ),
                                        ],
                                      )
                                          : GestureDetector(
                                        onTap: () {
                                          _showBottomSheet(context, data?.orderId ?? '');
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            CustomNetworkImage(
                                              imageUrl: "https://oncash.in/media/partner-app/businessman.png",
                                              height: AppSizes.buttonFont * 1.5,
                                              width: AppSizes.buttonFont * 1.5,
                                              fit: BoxFit.cover,
                                            ),
                                            SizedBox(width: AppSizes.smallSpacing / 2),
                                            CommonText(
                                              "Assign",
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.blackColor,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: AppSizes.screenWidth * 0.02),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: _isAddressExpanded
                                        ? null
                                        : () {
                                      setState(() => _isAddressExpanded = true);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: _isAddressExpanded
                                            ? AppColors.teritaryGreenColor.withOpacity(0.5)
                                            : AppColors.teritaryGreenColor,
                                        borderRadius: BorderRadius.circular(12.0),
                                        boxShadow: _isAddressExpanded
                                            ? []
                                            : [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.3),
                                            spreadRadius: 1,
                                            blurRadius: 6,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            CustomNetworkImage(
                                              imageUrl: "https://oncash.in/media/partner-app/sent.png",
                                              height: AppSizes.buttonFont * 1.5,
                                              width: AppSizes.buttonFont * 1.5,
                                              fit: BoxFit.cover,
                                            ),
                                            SizedBox(width: AppSizes.smallSpacing / 2),
                                            CommonText(
                                              "Address",
                                              fontWeight: FontWeight.w500,
                                              color: _isAddressExpanded ? Colors.grey.shade700 : AppColors.blackColor,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: AppSizes.screenWidth * 0.02),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      showRescheduleSheet(
                                        orderId: data?.orderId ?? "",
                                        deviceName: data?.model?.title ?? '',
                                        context: context,
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.teritaryGreenColor,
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
                                        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            CustomNetworkImage(
                                              imageUrl: "https://oncash.in/media/partner-app/fast-delivery1.png",
                                              height: AppSizes.buttonFont * 1.5,
                                              width: AppSizes.buttonFont * 1.2,
                                              fit: BoxFit.cover,
                                            ),
                                            SizedBox(width: AppSizes.smallSpacing / 2),
                                            CommonText(
                                              "Re-sched",
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.blackColor,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: AppSizes.screenWidth * 0.02),
                              ],
                            ),
                            SizedBox(height: AppSizes.mediumSpacing),
                            if (_isAddressExpanded) _buildExpandedAddress(data, AppSizes.buttonFont),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: AppSizes.mediumSpacing),

                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      color: AppColors.whiteColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CommonText(
                            _getStepTitle(ctrl.currentStep.value),
                            fontWeight: FontWeight.w500,
                            color: AppColors.textGrey,
                            fontSize: AppSizes.buttonFont * 1.2,
                          ),
                          SizedBox(height: AppSizes.smallSpacing),
                          _buildStepContent(ctrl, context),
                          SizedBox(height: AppSizes.mediumSpacing),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ──────────────────────────────────────────────
  // Reschedule Bottom Sheet (fully using AppSizes)
  // ──────────────────────────────────────────────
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
                    SizedBox(height: AppSizes.mediumSpacing / 2),

                    CommonText(
                      "Device",
                      fontSize: AppSizes.titleFont,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor,
                    ),
                    SizedBox(height: AppSizes.smallSpacing / 2),
                    CommonText(
                      deviceName,
                      fontSize: AppSizes.largeNumberFont/2,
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
                            onTap: () => LeadsController.to.selectedTimeSlotIndex.value = index,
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
                          ? const AppCommonLoader(loaderSize: 12, loaderColor: AppColors.whiteColor)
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

  Widget _buildExpandedAddress(dynamic data, double fontSize) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                "Delivery Address Details",
                fontSize: fontSize * 1.2,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryColor,
              ),
              IconButton(
                icon: const Icon(
                  CupertinoIcons.xmark_seal,
                  color: AppColors.primaryColor,
                  size: 25,
                ),
                onPressed: () => setState(() => _isAddressExpanded = false),
              ),
            ],
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: CommonText(
              "Customer: ${data?.user?.name ?? 'N/A'}",
              fontSize: fontSize + 2,
            ),
            subtitle: CommonText(
              "Address: ${data?.allDetails?.address ?? 'N/A'}",
              fontSize: fontSize + 2,
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // Bottom Sheet for Assign Executive (same as before, minor spacing cleanup)
  // ──────────────────────────────────────────────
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
                const Center(child: CommonText("Assign Executive", fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                const CommonText("No executives available"),
                const SizedBox(height: 30),
                Center(child: CommonButton(text: "Close", onPressed: () => Get.back())),
              ],
            ),
          );
        }

        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            String? selectedExeId = LeadsController.to.exeId.value.isEmpty ? null : LeadsController.to.exeId.value;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(child: CommonText("Assign Executive", fontSize: 18, fontWeight: FontWeight.bold)),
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
                      setState(() => selectedExeId = newValue);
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

  String _getStepTitle(int step) {
    switch (step) {
      case 0:
        return "Device Details";
      case 1:
        return "Payment Method";
      case 2:
        return "Proof";
      case 3:
        return "Complete";
      default:
        return "Device Details";
    }
  }

  Widget _buildStepContent(LeadsController ctrl, BuildContext context) {
    switch (ctrl.currentStep.value) {
      case 0:
        return _deviceListYesOrNo();
      case 1:
        return _paymentUI();
      case 2:
        return _proofUI(ctrl, context);
      case 3:
        return _completeUI(context);
      default:
        return const SizedBox();
    }
  }

  Widget _deviceListYesOrNo() {
    final lead = LeadsController.to.selectedTab.value == LeadTab.today
        ? LeadsController.to.todayPickupLeads[LeadsController.to.detailIndex.value]
        : LeadsController.to.ongoingLiveLeads[LeadsController.to.detailIndex.value];

    final itemName = lead.itemName;
    final qaDetails = itemName?.qaDetails ?? [];
    final summary = lead.summary ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // QA Details
        for (var qaData in qaDetails)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: qaData.processedAnswer ?? '',
                    style: TextStyle(
                      color: (qaData.processedAnswer ?? '').toLowerCase() == "yes"
                          ? AppColors.greenVariant1Color
                          : Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  TextSpan(
                    text: "\t\t\t${qaData.questionName ?? ''}",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Summary (Yes details)
        if (summary.isNotEmpty)
          for (var item in summary)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.fieldName ?? '',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  for (var value in item.selectedValues ?? [])
                    Text(
                      value,
                      style: const TextStyle(
                        color: AppColors.greenVariant1Color,
                        fontSize: 14,
                      ),
                    ),
                ],
              ),
            ),
      ],
    );
  }

  Widget _paymentUI() {
    final lead = LeadsController.to.selectedTab.value == LeadTab.today
        ? LeadsController.to.todayPickupLeads[LeadsController.to.detailIndex.value]
        : LeadsController.to.ongoingLiveLeads[LeadsController.to.detailIndex.value];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (lead.paymentDetails?.accountHolderName != null)
          CommonText("Name: ${lead.paymentDetails?.accountHolderName}",
              textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
        if (lead.paymentDetails?.paymentMethod != null)
          CommonText("Payment Method: ${lead.paymentDetails?.paymentMethod}",
              textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
        if (lead.paymentDetails?.accountNumber != null)
          CommonText("Acc/No: ${lead.paymentDetails?.accountNumber}",
              textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
        if (lead.paymentDetails?.upiId != null)
          CommonText("UPI ID: ${lead.paymentDetails?.upiId}",
              textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
        if (lead.paymentDetails?.bankName != null)
          CommonText("Bank Name: ${lead.paymentDetails?.bankName}",
              textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
        if (lead.paymentDetails?.ifscCode != null)
          CommonText("IFSC code: ${lead.paymentDetails?.ifscCode}",
              textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
        CommonText("Price: ₹${lead.price}",
            textAlign: TextAlign.center, fontWeight: FontWeight.w500, color: AppColors.textGrey, fontSize: 18),
      ],
    );
  }

  Widget _proofUI(LeadsController ctrl, BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: nameController,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(15),
          ],
          decoration: const InputDecoration(
            labelText: "Enter IMEI NO 1",
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: AppSizes.mediumSpacing),
        TextField(
          controller: mobileController,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(15),
          ],
          decoration: const InputDecoration(
            labelText: "Enter IMEI NO 2",
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: AppSizes.mediumSpacing * 1.5),

        // Proof 1 Upload
        GestureDetector(
          onTap: () async {
            FocusManager.instance.primaryFocus?.unfocus();
            final source = await showDialog<ImageSource>(
              context: context,
              builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: const Text("Upload Proof 1"),
                content: const Text("Choose how to add proof photo"),
                actions: [
                  TextButton.icon(icon: const Icon(Icons.camera_alt), label: const Text("Take Photo"), onPressed: () => Navigator.pop(context, ImageSource.camera)),
                  TextButton.icon(icon: const Icon(Icons.photo_library), label: const Text("Choose from Gallery"), onPressed: () => Navigator.pop(context, ImageSource.gallery)),
                  TextButton(child: const Text("Cancel", style: TextStyle(color: Colors.grey)), onPressed: () => Navigator.pop(context)),
                ],
              ),
            );
            if (source != null) {
              final XFile? pickedFile = await ImagePicker().pickImage(source: source, imageQuality: 85);
              if (pickedFile != null) {
                ctrl.proofDocumentPhoto.value = XFile(pickedFile.path);
              }
            }
          },
          child: Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor, width: 2),
              borderRadius: BorderRadius.circular(12),
              color: AppColors.primaryColor.withOpacity(0.05),
            ),
            child: Obx(() {
              final imageFile = ctrl.proofDocumentPhoto.value;
              return imageFile == null
                  ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.add_photo_alternate_outlined, size: 70, color: AppColors.primaryColor),
                  SizedBox(height: 16),
                  Text(
                    "Tap to Upload Proof\n(Take Photo or Choose from Gallery)",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.primaryColor, fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(File(imageFile.path), fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              );
            }),
          ),
        ),

        SizedBox(height: AppSizes.mediumSpacing),

        // Proof 2 Upload (same structure)
        GestureDetector(
          onTap: () async {
            // ... same logic as above for second proof
            FocusManager.instance.primaryFocus?.unfocus();
            final source = await showDialog<ImageSource>(
              context: context,
              builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: const Text("Upload Proof 2"),
                content: const Text("Choose how to add proof photo"),
                actions: [
                  TextButton.icon(icon: const Icon(Icons.camera_alt), label: const Text("Take Photo"), onPressed: () => Navigator.pop(context, ImageSource.camera)),
                  TextButton.icon(icon: const Icon(Icons.photo_library), label: const Text("Choose from Gallery"), onPressed: () => Navigator.pop(context, ImageSource.gallery)),
                  TextButton(child: const Text("Cancel", style: TextStyle(color: Colors.grey)), onPressed: () => Navigator.pop(context)),
                ],
              ),
            );
            if (source != null) {
              final XFile? pickedFile = await ImagePicker().pickImage(source: source, imageQuality: 85);
              if (pickedFile != null) {
                ctrl.secondProofDocument.value = XFile(pickedFile.path);
              }
            }
          },
          child: Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor, width: 2),
              borderRadius: BorderRadius.circular(12),
              color: AppColors.primaryColor.withOpacity(0.05),
            ),
            child: Obx(() {
              final imageFile = ctrl.secondProofDocument.value;
              return imageFile == null
                  ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.add_photo_alternate_outlined, size: 70, color: AppColors.primaryColor),
                  SizedBox(height: 16),
                  Text(
                    "Tap to Upload Proof\n(Take Photo or Choose from Gallery)",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.primaryColor, fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(File(imageFile.path), fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              );
            }),
          ),
        ),

        SizedBox(height: AppSizes.mediumSpacing),

        Obx(() {
          if (ctrl.proofDocumentPhoto.value != null || ctrl.secondProofDocument.value != null) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.check_circle, color: Colors.green, size: 20),
                SizedBox(width: 8),
                Text(
                  "Proof photo(s) added",
                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                ),
              ],
            );
          }
          return const SizedBox();
        }),
      ],
    );
  }

  Widget _completeUI(BuildContext context) {
    return Column(
      children: [
        TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(milliseconds: 800),
          builder: (context, double value, child) => Transform.scale(
            scale: value,
            child: const Icon(Icons.check_circle, color: Colors.green, size: 100),
          ),
        ),
        SizedBox(height: AppSizes.mediumSpacing),
        const Text(
          "Lead Completed Successfully!",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryColor),
        ),
        SizedBox(height: AppSizes.mediumSpacing * 2),
        _buildCompletedStep("Device Details"),
        _buildCompletedStep("Payment Method"),
        _buildCompletedStep("Proof"),
      ],
    );
  }

  Widget _buildCompletedStep(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.smallSpacing),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: AppColors.primaryColor, size: 30),
          SizedBox(width: AppSizes.mediumSpacing),
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }

  Widget _bottomNavBar(LeadsController ctrl, BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.screenWidth * 0.08, vertical: AppSizes.mediumSpacing),
      child: Obx(
            () => Row(
          children: [
            if (ctrl.currentStep.value > 2)
              Expanded(
                child: SizedBox(
                  height: AppSizes.buttonHeight,
                  child: CommonButton(
                    onPressed: () => Get.offAllNamed('nav_bar'),
                    text: "Continue",
                    icon: const Icon(CupertinoIcons.right_chevron, size: 18, color: AppColors.whiteColor),
                    color: AppColors.primaryColor,
                    borderRadius: 12,
                    textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.whiteColor),
                    elevation: 0,
                  ),
                ),
              )
            else ...[
              Expanded(
                child: SizedBox(
                  height: AppSizes.buttonHeight,
                  child: CommonButton(
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          title: const Text("Cancel?"),
                          content: const Text("Are you sure you want to cancel? Your changes will not be saved."),
                          actions: [
                            TextButton(onPressed: Get.back, child: const Text("No")),
                            TextButton(
                              onPressed: () {
                                Get.back();
                                Get.toNamed("/cancel_lead");
                              },
                              child: const Text("Yes", style: TextStyle(color: AppColors.lightRed)),
                            ),
                          ],
                        ),
                      );
                    },
                    text: "Cancel",
                    color: AppColors.lightRed,
                    borderRadius: 12,
                    textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.whiteColor),
                    elevation: 0,
                  ),
                ),
              ),
              SizedBox(width: AppSizes.mediumSpacing),
              if (ctrl.currentStep.value > 0)
                Expanded(
                  child: SizedBox(
                    height: AppSizes.buttonHeight,
                    child: CommonButton(
                      onPressed: ctrl.previousStep,
                      text: "Back",
                      color: AppColors.primaryColor,
                      borderRadius: 12,
                      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.whiteColor),
                      elevation: 0,
                    ),
                  ),
                ),
              if (ctrl.currentStep.value > 0) SizedBox(width: AppSizes.mediumSpacing),
              Expanded(
                child: SizedBox(
                  height: AppSizes.buttonHeight,
                  child: CommonButton(
                    onPressed: () {
                      if (ctrl.currentStep.value == 2) {
                        ctrl.submitProof(context, nameController.text, mobileController.text);
                      } else {
                        ctrl.nextStep();
                      }
                    },
                    text: ctrl.currentStep.value == 2 ? "Submit" : "Next",
                    color: AppColors.primaryColor,
                    borderRadius: 12,
                    textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.whiteColor),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}