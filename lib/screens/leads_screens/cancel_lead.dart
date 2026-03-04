
import 'package:oncash_partner/utils/common_import.dart';

class CancelLead extends StatefulWidget {
  const CancelLead({super.key});

  @override
  State<CancelLead> createState() => _CancelLeadState();
}

class _CancelLeadState extends State<CancelLead> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final reasonData = LeadsController.to.cancelLeadsResponseModel.data;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: CommonAppBar(
        title: "Cancel Lead",
        showNotificationWithDot: true,
        showBackButton: true,
      ),
      body:
      Padding(
          padding: const EdgeInsets.all(16.0),
          child:(( LeadsController.to.cancelLeadsResponseModel?.data) ==  null || (LeadsController.to.cancelLeadsResponseModel.data!.isEmpty ))  ?
          AppCommonLoader(
            loaderSize: 20,
            loaderColor: AppColors.primaryColor,
          ) :
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.03),

                // Title Text
                CommonText(
                  "Why do you want to cancel this lead?",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),

                SizedBox(height: screenHeight * 0.02),

                // Reason Label
                CommonText(
                  "Select Reason",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.greyColor,
                ),
                SizedBox(height: screenHeight * 0.01),

                // Fixed Dropdown
                DropdownButtonFormField<String>(
                  value: LeadsController.to.selectedReason, // Must be String?
                  hint: const Text("Choose a reason"),
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  elevation: 5,
                  borderRadius: BorderRadius.circular(10),
                  dropdownColor: AppColors.whiteColor,
                  decoration: InputDecoration(
                    fillColor: AppColors.whiteColor,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.primaryColor,
                        width: 1.5,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.red),
                    ),
                  ),
                  items: reasonData?.map((Datum reasonData) {
                    return DropdownMenuItem<String>(
                      value:
                      reasonData.reason ?? '', // Value is the reason string
                      child: Text(
                        reasonData.reason ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textGrey,
                        ),
                      ),
                    );
                  }).toList(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a reason for cancellation";
                    }
                    return null;
                  },
                  onChanged: (String? newValue) {
                    setState(() {
                      LeadsController.to.selectedReason = newValue;
                      LeadsController.to.selectedReasonId = reasonData?.firstWhere((item) => item.reason == newValue)?.id;
                    });
                  },
                ),

                const Spacer(),

                // Cancel Lead Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: CommonButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Get.dialog(
                          AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            title: const Text("Cancel Lead?"),
                            content: Text(
                              "This lead will be cancelled with reason:\n\n'${LeadsController.to.selectedReason}'",
                              style: const TextStyle(fontSize: 15),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Get.back(),
                                child: const Text("No, Keep Lead"),
                              ),
                              TextButton(
                                onPressed: () {
                                  Get.back(); // Close dialog
                                  Get.back(); // Close cancel screen

                                  LeadsController.to.cancelLead();

                                  // TODO: Call actual API to cancel lead

                                },
                                child: const Text(
                                  "Yes, Cancel",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    text: "Cancel Lead",
                    color: AppColors.lightRed,
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.whiteColor,
                    ),
                    borderRadius: 10.0,
                    elevation: 6,
                    shadowColor: AppColors.errorRed
                  ),
                ),

                SizedBox(height: screenHeight * 0.03),
              ],
            ),
          ),


    ));
  }
}
