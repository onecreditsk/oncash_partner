import 'package:oncash_partner/utils/common_import.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HomeController.to.getDashboard();
    });
  }

  void doRefresh() {
    HomeController.to.getDashboard();
  }

  // ──────────────────────────────────────────────
  // Small reusable pieces
  // ──────────────────────────────────────────────

  Widget _gradientDot() {
    return Container(
      height: 12,
      width: 12,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFAC6289),
            Color(0xFF6A3752),
            Color(0xFF1E1218),
          ],
        ),
      ),
    );
  }

  Widget _pillNumber(String count) {
    return CommonText(
      count,
      fontWeight: FontWeight.w800,
      color: AppColors.primaryColor,
      textAlign: TextAlign.center,
      fontSize: AppSizes.isTablet ? AppSizes.effectiveHeight * 0.02 : 16,
    );
  }

  Widget _pillLabel(String label) {
    return CommonText(
      label,
      fontWeight: FontWeight.w500,
      color: AppColors.primaryColor,
      textAlign: TextAlign.center,
      fontSize: AppSizes.isTablet
          ? AppSizes.screenWidth * 0.02
          : AppSizes.screenWidth * 0.03,
    );
  }

  Widget _buildPill({
    required String count,
    required String label,
    bool extraBottomSpace = false,
  }) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: AppColors.sandalColor,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: AppSizes.pillPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            _gradientDot(),
            const SizedBox(height: 12),
            _pillNumber(count),
            const SizedBox(height: 8),
            _pillLabel(label),
            if (extraBottomSpace) ...[
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSmallLabel(String text, {Color? color}) {
    return CommonText(
      text,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.primaryColor,
      fontSize: AppSizes.isTablet
          ? AppSizes.screenWidth * 0.02
          : AppSizes.screenWidth * 0.03,
    );
  }

  Widget _buildBigNumber(String value, {Color? color}) {
    return CommonText(
      value,
      fontWeight: FontWeight.w800,
      color: color ?? AppColors.primaryColor,
      textAlign: TextAlign.center,
      fontSize: AppSizes.largeNumberFont,
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        await showExitDialog();
      },
      child: Obx(
            () {
          final dashboard = HomeController.to.dashboardResponseModel;

          if (HomeController.to.isLoading.value ||
              dashboard.name == null) {
            return const Center(
              child: AppCommonLoader(
                loaderSize: 40,
                loaderColor: AppColors.primaryColor,
              ),
            );
          }

          return RefreshIndicator(
            color: AppColors.primaryColor,
            backgroundColor: AppColors.whiteColor,
            onRefresh: () async => doRefresh(),
            child: Scaffold(
              backgroundColor: AppColors.whiteColor,
              appBar: HomeAppBar(
                showMenu: true,
                showNotifications: true,
                showLogo: true,
                title: "Hi, ${dashboard.name}",
                showBackButton: false,
                rating: dashboard.rating.toString(),
              ),
              body: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizes.smallSpacing),

                      CommonText(
                        "Overall Lead Details",
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                        fontSize: AppSizes.titleFont,
                      ),

                      SizedBox(height: AppSizes.smallSpacing),

                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(15.0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 2,
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.effectiveHeight * 0.01,
                            vertical: AppSizes.screenWidth * 0.03,
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CommonText(
                                    "(${dashboard.performance}%)",
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primaryColor,
                                    textAlign: TextAlign.center,
                                    fontSize: AppSizes.titleFont,
                                  ),
                                  const SizedBox(height: 4),
                                  CommonText(
                                    "Performance",
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primaryColor,
                                    textAlign: TextAlign.center,
                                    fontSize: AppSizes.titleFont,
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    color: AppColors.sandalColor,
                                    height: 1.5,
                                    width: AppSizes.screenWidth * 0.45,
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Column(
                                        children: [
                                          CommonText(
                                            dashboard.totalLeads.toString(),
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.primaryColor,
                                            textAlign: TextAlign.center,
                                            fontSize: AppSizes.titleFont,
                                          ),
                                          const SizedBox(height: 4),
                                          CommonText(
                                            "Total Leads",
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.primaryColor,
                                            textAlign: TextAlign.center,
                                            fontSize: AppSizes.titleFont,
                                          ),
                                        ],
                                      ),
                                      SizedBox(width: AppSizes.screenWidth * 0.06),
                                      Column(
                                        children: [
                                          CommonText(
                                            dashboard.completedLeads.toString(),
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.primaryColor,
                                            textAlign: TextAlign.center,
                                            fontSize: AppSizes.titleFont,
                                          ),
                                          const SizedBox(height: 4),
                                          CommonText(
                                            "Completed",
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.primaryColor,
                                            textAlign: TextAlign.center,
                                            fontSize: AppSizes.titleFont,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Spacer(),
                              _buildPill(
                                count: dashboard.droppedLeads.toString(),
                                label: "User\nDropped",
                                extraBottomSpace: true,
                              ),
                              SizedBox(width: AppSizes.screenWidth * 0.02),
                              _buildPill(
                                count: dashboard.cancelledLeads.toString(),
                                label: "Cancelled",
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: AppSizes.mediumSpacing),

                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                LeadsController.to.pickList();
                                Get.toNamed('/pick_leads_screen');
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    "New Leads",
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor,
                                    fontSize: AppSizes.titleFont,
                                  ),
                                  const SizedBox(height: 8),
                                  Stack(
                                    children: [
                                      Container(
                                        height: AppSizes.cardHeight,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16.0),
                                        decoration: BoxDecoration(
                                          color: AppColors.sandalColor,
                                          borderRadius:
                                          BorderRadius.circular(18.0),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey
                                                  .withOpacity(0.5),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Center(
                                        child: Padding(
                                          padding:
                                          const EdgeInsets.only(top: 34.0),
                                          child: CommonText(
                                            dashboard.pickLeadsCount.toString(),
                                            fontWeight:
                                            AppSizes.isTablet
                                                ? FontWeight.w800
                                                : FontWeight.w600,
                                            color: AppColors.primaryColor,
                                            textAlign: TextAlign.center,
                                            fontSize: AppSizes.largeNumberFont,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        left: 0,
                                        right: 0,
                                        child: Container(
                                          height: AppSizes.buttonHeight,
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryColor,
                                            borderRadius:
                                            BorderRadius.circular(10.0),
                                          ),
                                          child: Center(
                                            child: CommonText(
                                              "Pick Leads",
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.whiteColor,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: AppSizes.screenWidth * 0.03),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                LeadsController.to.liveLeadsList();
                                BottomNavController.to.changeIndex(1);
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonText(
                                    "Live Leads",
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor,
                                    fontSize: AppSizes.titleFont,
                                  ),
                                  const SizedBox(height: 8),
                                  Stack(
                                    children: [
                                      Container(
                                        height: AppSizes.cardHeight,
                                        decoration: BoxDecoration(
                                          color: AppColors.teritaryGreenColor,
                                          borderRadius:
                                          BorderRadius.circular(18.0),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey
                                                  .withOpacity(0.5),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        padding: const EdgeInsets.fromLTRB(
                                            10.0, 25.0, 10.0, 10.0),
                                        child: Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Column(
                                              children: [
                                                _buildBigNumber(
                                                  dashboard.newLeads.toString(),
                                                  color: AppColors.sandalColor,
                                                ),
                                                _buildSmallLabel(
                                                  "New Lead",
                                                  color: AppColors.sandalColor,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                                width: AppSizes.screenWidth *
                                                    0.02),
                                            Column(
                                              children: [
                                                _buildBigNumber(
                                                  dashboard.inProgressLeads
                                                      .toString(),
                                                ),
                                                _buildSmallLabel("In progress"),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        left: 0,
                                        right: 0,
                                        child: Container(
                                          height: AppSizes.buttonHeight,
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryColor,
                                            borderRadius:
                                            BorderRadius.circular(10.0),
                                          ),
                                          child: Center(
                                            child: CommonText(
                                              "View all",
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.whiteColor,
                                              fontSize: AppSizes.buttonFont,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: AppSizes.mediumSpacing),

                      CommonText(
                        "Executive",
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                        fontSize: AppSizes.titleFont,
                      ),

                      SizedBox(height: AppSizes.smallSpacing),

                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => Get.toNamed('/executive_list'),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.0),
                                  color: AppColors.teritaryGreenColor,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 5,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20.0, vertical: 20),
                                  child: Column(
                                    children: [
                                      CommonText(
                                        dashboard.totalExecutives.toString(),
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primaryColor,
                                        fontSize: AppSizes.titleFont * 1.5,
                                      ),
                                      _buildSmallLabel("Total Executive",
                                          color: AppColors.blackColor
                                              .withOpacity(0.7)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: AppSizes.screenWidth * 0.03),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => Get.toNamed('/add_executive'),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.0),
                                  color: AppColors.whiteColor,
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
                                      horizontal: 20, vertical: 20),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          CustomNetworkImage(
                                            imageUrl:
                                            "https://oncash.in/media/partner-app/businessman.png",
                                            height: 20,
                                            width: 20,
                                            fit: BoxFit.cover,
                                          ),
                                          const SizedBox(width: 6),
                                          Icon(
                                            Icons.add,
                                            size: 28,
                                            color: AppColors.blackColor,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      _buildSmallLabel(
                                        "Add Executive",
                                        color: AppColors.blackColor
                                            .withOpacity(0.7),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: AppSizes.smallSpacing),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> showExitDialog() async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Exit App'),
          content: const Text('Are you sure you want to exit?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('No'),
            ),
            TextButton(
              onPressed: SystemNavigator.pop,
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
  }
}