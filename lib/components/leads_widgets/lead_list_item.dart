
import 'package:oncash_partner/utils/common_import.dart';

class LeadsListItem extends StatelessWidget {
  final String productName;
  final String capacity;
  final String customerName;
  final String leadId;
  final String location;
  final DateTime? timeSlot;
  final String? timing;
  final String productImageUrl;
  final String assignedPerson;
  final VoidCallback? onTap;
  final VoidCallback? assignExe;
  final VoidCallback? reschedule;
  final bool toAssign;
  final bool isRescheduled;
  final String price;
  final Color color;
  final bool toShowRow;
  final Widget? extraWidget;
  final bool? isHistory;
  final VoidCallback? onCall;
  final bool isthirdRow;

  const LeadsListItem({
    super.key,
    required this.productName,
    required this.capacity,
    required this.customerName,
    required this.toAssign,
    required this.isRescheduled,
    required this.leadId,
    required this.location,
    this.timeSlot,
    required this.productImageUrl,
    required this.assignedPerson,
    this.onTap,
    this.assignExe,
    this.reschedule,
    required this.price,
    required this.color,
    this.toShowRow = true,
    this.isHistory = false,
    this.isthirdRow = false,
    this.extraWidget,
    this.timing,
    this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final Orientation orientation = MediaQuery.of(context).orientation;
    final bool isTablet = screenWidth > 700;

    final double effectiveHeight = orientation == Orientation.landscape
        ? screenWidth
        : screenHeight;
    // Responsive sizes
    final double imageSize = screenWidth * (isTablet ? 0.15 : 0.18);

    final double productFontSize = isTablet
        ? screenWidth * 0.028
        : screenWidth * 0.032;
    final double capacityFontSize = isTablet
        ? screenWidth * 0.026
        : screenWidth * 0.036;
    final double customerFontSize = isTablet
        ? screenWidth * 0.028
        : screenWidth * 0.032;
    final double idFontSize = isTablet
        ? screenWidth * 0.024
        : screenWidth * 0.032;
    final double priceFontSize = isTablet
        ? screenWidth * 0.028
        : screenWidth * 0.038;
    final double locationFontSize = isTablet
        ? screenWidth * 0.025
        : screenWidth * 0.033;
    final double timingFontSize = isTablet
        ? screenWidth * 0.028
        : screenWidth * 0.034;
    final double historyAssignedFontSize = isTablet
        ? screenWidth * 0.030
        : screenWidth * 0.038;
    final double historyIconSize = screenWidth * (isTablet ? 0.06 : 0.05);
    final double bellIconSize = screenWidth * (isTablet ? 0.07 : 0.06);

    final double pillHorizontalPadding = screenWidth * (isTablet ? 0.05 : 0.04);
    final double pillVerticalPadding =
        effectiveHeight * (isTablet ? 0.012 : 0.010);

    return Container(
      decoration: BoxDecoration(
        color: color,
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
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              screenWidth * 0.01,      screenWidth * 0.02,       screenWidth * 0.01, 0
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: onTap ?? () => Get.toNamed('/leads_detail_screen'),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: screenWidth * 0.01),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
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
                          padding: const EdgeInsets.all(10.0),
                          child: CustomNetworkImage(
                            imageUrl: productImageUrl,
                            width: imageSize,
                            height: imageSize,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.03),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product name + capacity in same row
                            Row(
                              children: [
                                CommonText(
                                  productName,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blackColor,
                                  fontSize: productFontSize,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(width: 12),
                                CommonText(
                                  capacity,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.blackColor,
                                  fontSize: capacityFontSize,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                            SizedBox(height: effectiveHeight * 0.006),
                            CommonText(
                              customerName,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryColor,
                              fontSize: customerFontSize,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CommonText(
                                  "ID: $leadId",
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.lightGreyColor,
                                  fontSize: idFontSize,
                                ),
                                CommonText(
                                  price,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.greenVariant1Color,
                                  fontSize: priceFontSize,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CommonText(
                                  location,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blackColor,
                                  fontSize: locationFontSize,
                                ),
                                (isHistory == true)
                                    ? Row(
                                        children: [
                                          CustomNetworkImage(
                                            imageUrl:
                                                "https://oncash.in/media/partner-app/businessman.png",
                                            height: historyIconSize,
                                            width: historyIconSize,
                                            fit: BoxFit.cover,
                                          ),
                                          SizedBox(width: 8),
                                          CommonText(
                                            assignedPerson,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.blackColor,
                                            fontSize: historyAssignedFontSize,
                                          ),
                                        ],
                                      )
                                    : Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: pillHorizontalPadding / 3,
                                          vertical: pillVerticalPadding / 1.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.lightBrownColor,
                                          borderRadius: BorderRadius.circular(
                                            isTablet ? 24.0 : 20.0,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            CommonText(
                                              timing ?? '',
                                              fontSize: timingFontSize / 1.3,
                                              color: Colors.brown,
                                              textAlign: TextAlign.center,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            SizedBox(width: 6),
                                            if (isRescheduled)
                                              CustomNetworkImage(
                                                imageUrl:
                                                    "https://oncash.in/media/partner-app/Refresh_light.png",
                                                height: 14,
                                                width: 18,
                                                fit: BoxFit.cover,
                                              ),
                                          ],
                                        ),
                                      ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: effectiveHeight * 0.01),
                if (toShowRow)
                  Container(color: AppColors.dividerGreenColor, height: 1.2),
                if (toShowRow)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(width: effectiveHeight * 0.01),
                      Expanded(
                        child: _buildActionItem(
                          "https://oncash.in/media/partner-app/businessman.png",
                          "",
                          toAssign,
                          false,
                          context,
                          true,
                          assignExe ?? () {},
                          effectiveHeight,
                          screenWidth,
                          isTablet,
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.03),
                      Expanded(
                        child: _buildActionItem(
                          "https://oncash.in/media/partner-app/fast-delivery1.png",
                          "Re-sched",
                          false,
                          false,
                          context,
                          false,
                          reschedule ?? () {},
                          effectiveHeight,
                          screenWidth,
                          isTablet,
                        ),
                      ),
                    ],
                  ),
                extraWidget ?? SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(
    String imageUrl,
    String text,
    bool toAssign,
    bool isCall,
    BuildContext context,
    bool isExecutive,
    VoidCallback onTap,
    double effectiveHeight,
    double screenWidth,
    bool isTablet,
  ) {
    final double actionIconSize = screenWidth * (isTablet ? 0.040 : 0.055);
    final double actionFontSize = isTablet
        ? screenWidth * 0.020
        : screenWidth * 0.033;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: effectiveHeight * 0.010,
          horizontal: screenWidth * 0.06,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isCall
                ? Icon(
                    Icons.phone_in_talk_outlined,
                    size: actionIconSize,
                    color: AppColors.greenVariant1Color,
                  )
                : CustomNetworkImage(
                    imageUrl: imageUrl,
                    height: actionIconSize,
                    width: actionIconSize,
                    fit: BoxFit.cover,
                  ),
            SizedBox(width: screenWidth * 0.02),
            isExecutive && toAssign
                ? Icon(
                    Icons.link,
                    color: AppColors.primaryColor,
                    size: actionIconSize,
                  )
                : CommonText(
                    isExecutive
                        ? (assignedPerson.isNotEmpty
                              ? assignedPerson
                              : " - - - ")
                        : text,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackColor,
                    fontSize: actionFontSize,
                  ),
          ],
        ),
      ),
    );
  }

}
