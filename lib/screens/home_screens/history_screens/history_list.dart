import 'package:oncash_partner/utils/common_import.dart' hide HistoryTab;
import 'history_controller.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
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
            title: "History",
            leadsCount: HistoryController.to.currentHistoryLeadsCount,
            showNotificationWithDot: true,
            leadsTitle: HistoryController.to.currentHistoryTabTitle,
            showBackButton: true,
            toHome: true,
          ),
          body: HistoryController.to.isLoading.value == true
              ? AppCommonLoader(
                  loaderSize: 20,
                  loaderColor: AppColors.primaryColor,
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    HistoryController.to.allLeadsList();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        SizedBox(height: screenHeight * 0.02),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(8.0),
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
                              vertical: 12.0,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildTab(
                                    title:
                                        "Completed (${HistoryController.to.completedLeads.length})",
                                    tab: HistoryTab.completed,
                                  ),
                                ),
                                Expanded(
                                  child: _buildTab(
                                    title:
                                        "Cancelled (${HistoryController.to.cancelledLeads.length})",
                                    tab: HistoryTab.cancelled,
                                  ),
                                ),
                                Expanded(
                                  child: _buildTab(
                                    title:
                                        "Dropped (${HistoryController.to.droppedLeads.length})",
                                    tab: HistoryTab.dropped,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        Expanded(child: showList(context)),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildTab({required String title, required HistoryTab tab}) {
    final bool isSelected =
        HistoryController.to.selectedHistoryTab.value == tab;
    return InkWell(
      onTap: () {
        HistoryController.to.selectedHistoryTab.value = tab;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: CommonText(
            title,
            color: isSelected ? Colors.white : AppColors.textGrey,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget showList(BuildContext context) {
    final controller = HistoryController.to;
    final List<AllLeadsDatum> leads = controller.currentHistoryLeads;
    final double screenHeight = MediaQuery.of(context).size.height;

    if (leads.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: AppCommonNoDataFound(
          height: MediaQuery.of(context).size.height * 0.3,
          width: MediaQuery.of(context).size.width * 0.5,
          withText: true,
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemCount: leads.length,
      padding: EdgeInsets.only(bottom: screenHeight * 0.07),
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final data = leads[index];
        return LeadsListItem(
          toAssign: false,
          price: "₹${data.price}",

          productName: data.model?.title ?? '',
          customerName: data.user?.name ?? '',
          leadId: data.orderId.toString() ?? '',
          location: data.city ?? '',
          timing: "${data.shipping?.pickupDate} ${data.shipping?.pickupTime}",
          productImageUrl: data.model?.modelImg ?? '',
          isRescheduled: false,
          color: AppColors.whiteColor,
          onTap: () {},
          assignedPerson: '',
          capacity: data.capacity ?? '',
          toShowRow: false,
        );
      },
    );
  }
}
