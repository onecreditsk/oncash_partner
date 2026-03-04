import 'package:oncash_partner/utils/common_import.dart';

class PickDetails extends StatefulWidget {
  final int? index;
  const PickDetails({super.key, this.index});

  @override
  State<PickDetails> createState() => _PickDetailsState();
}

class _PickDetailsState extends State<PickDetails> {
  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    final data = LeadsController.to.pickLeadsResponseModel.data?[widget.index!];

    return SafeArea(
      bottom: true,
      top: false,
      child: Scaffold(
        appBar: CommonAppBar(
          showBackButton: true,
          title: "Pick Leads",
          showNotificationWithDot: true,
          leadsCount: LeadsController.to.pickLeadsResponseModel.data?.length ?? 0,
          leadsTitle: "Total Leads",
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: AppSizes.mediumSpacing),

                LeadsListItem(
                  toAssign: false,
                  price: "₹${data?.price ?? ''}",
                  isRescheduled: false,
                  capacity: data?.capacity ?? '',
                  toShowRow: false,
                  onTap: () {},
                  color: AppColors.whiteColor,
                  productName: data?.model?.title ?? '',
                  customerName: data?.user?.name ?? '',
                  leadId: data?.orderId ?? '',
                  location: data?.city ?? '',
                  timing: "${data?.shipping?.pickupDate} ${data?.shipping?.pickupTime}",
                  productImageUrl: data?.model?.modelImg ?? '',
                  assignedPerson: "",
                  extraWidget: Column(
                    children: [
                      SizedBox(height: AppSizes.smallSpacing / 5),
                      Divider(
                        color: AppColors.lightBrownColor,
                        thickness: 1.5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: AppSizes.mediumSpacing),
                          CustomNetworkImage(
                            imageUrl: "https://oncash.in/media/partner-app/businessman.png",
                            height: 20,
                            width: 20,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.link,
                            color: AppColors.greenVariant1Color,
                            size: 28,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.smallSpacing),
                      Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          border: Border(
                            top: BorderSide(
                              color: AppColors.lightBrownColor,
                              width: 1.5,
                            ),
                            bottom: BorderSide(
                              color: AppColors.lightBrownColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 12.0,
                          ),
                          child: Center(
                            child: CommonText(
                              "Device Details",
                              fontWeight: FontWeight.w500,
                              color: AppColors.textGrey,
                              fontSize: AppSizes.titleFont,
                            ),
                          ),
                        ),
                      ),
                      _deviceListYesOrNo(),
                    ],
                  ),
                ),

                SizedBox(height: AppSizes.smallSpacing),

                SizedBox(
                  width: 120,
                  height: AppSizes.buttonHeight * 0.9,
                  child: CommonButton(
                    onPressed: () {
                      showPickConfirmationDialog(data?.orderId);
                    },
                    text: "Pick",
                    borderRadius: 8.0,
                    color: AppColors.primaryColor,
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.buttonFont,
                    ),
                    foregroundColor: AppColors.whiteColor,
                  ),
                ),

                SizedBox(height: AppSizes.mediumSpacing),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _deviceListYesOrNo() {
    final lead = LeadsController.to.pickLeadsResponseModel.data![widget.index!];
    final itemName = lead.itemName;
    final qaDetails = itemName?.qaDetails ?? [];
    final yesQuestionDetails = itemName?.yesQuestionDetails ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Yes/No questions
        ListView.builder(
          itemCount: qaDetails.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final qaData = qaDetails[index];
            return Padding(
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
            );
          },
        ),

        // Detailed fields from "yes" questions
        if (yesQuestionDetails.isNotEmpty)
          ListView.builder(
            itemCount: yesQuestionDetails.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemBuilder: (context, qIndex) {
              final yesDetail = yesQuestionDetails[qIndex];
              final fields = yesDetail.fieldsProcessed ?? [];

              return ListView.builder(
                itemCount: fields.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, fIndex) {
                  final field = fields[fIndex];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          field.fieldName ?? '',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: field.selectedValues?.length ?? 0,
                          itemBuilder: (context, vIndex) {
                            return Text(
                              field.selectedValues?[vIndex] ?? '',
                              style: const TextStyle(
                                color: AppColors.greenVariant1Color,
                                fontSize: 14,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
      ],
    );
  }

  void showPickConfirmationDialog(String? orderId) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Confirm Pick Lead"),
          content: const Text("Are you sure you want to pick this lead?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Cancel
              },
              child: const Text(
                "Cancel",
                style: TextStyle(
                  color: AppColors.greyColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                LeadsController.to.orderId.value = orderId ?? '';
                Navigator.of(dialogContext).pop();
                LeadsController.to.pickLead();
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
              ),
              child: const Text(
                "Pick",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}