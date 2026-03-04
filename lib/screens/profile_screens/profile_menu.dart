import 'package:oncash_partner/utils/common_import.dart';


class ProfileMenuScreen extends StatelessWidget {
  const ProfileMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes.init(context);

    final controller = ProfileController.to;

    // Grid responsive: 3 → 4 → 5 columns based on width (using AppSizes breakpoints)
    int crossAxisCount = 3;
    if (AppSizes.screenWidth > 600) crossAxisCount = 4;
    if (AppSizes.screenWidth > 1000) crossAxisCount = 5;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        HomeController.to.getDashboard();
        await Get.offAllNamed('/nav_bar');
      },
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: CommonAppBar(
          showNotificationWithDot: true,
          showBackButton: true,
          title: "Profile",
          toHome: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.screenWidth * 0.04),
            child: Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 1.0,
                      crossAxisSpacing: AppSizes.screenWidth * 0.04,
                      mainAxisSpacing: AppSizes.screenWidth * 0.04,
                    ),
                    itemCount: controller.menuItems.length,
                    itemBuilder: (context, index) {
                      final item = controller.menuItems[index];
                      return _buildMenuCard(
                        icon: item['icon'],
                        label: item['label'],
                        color: item['color'],
                        onTap: () async {
                          final dynamic rawDestination = item['onTap'];
                          final String destination = rawDestination is String ? rawDestination : '';

                          if (destination.startsWith('http')) {
                            final Uri url = Uri.parse(destination);
                            try {
                              bool launched = await launchUrl(
                                url,
                                mode: LaunchMode.platformDefault,
                              );
                              if (!launched) {
                                Get.snackbar('Error', 'Could not open the link. Please try again.');
                              }
                            } catch (e) {
                              Get.snackbar('Error', 'Failed to open the link. Check your browser settings.');
                            }
                          } else {
                            Get.toNamed(destination);
                          }
                        },
                      );
                    },
                  ),
                ),

                SizedBox(height: AppSizes.mediumSpacing),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildMenuCard(
                      icon: Icons.logout,
                      label: "Logout",
                      color: Colors.redAccent,
                      onTap: () => controller.logout(context),
                    ),
                  ],
                ),

                SizedBox(height: AppSizes.mediumSpacing),

                Center(
                  child: FutureBuilder<PackageInfo>(
                    future: PackageInfo.fromPlatform(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Text(
                          'v ...',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: AppSizes.smallTextFont,
                          ),
                        );
                      }
                      if (snapshot.hasData) {
                        final info = snapshot.data!;
                        return Text(
                          'v ${info.version}+${info.buildNumber}',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: AppSizes.smallTextFont,
                          ),
                        );
                      }
                      return Text(
                        'v unknown',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: AppSizes.smallTextFont,
                        ),
                      );
                    },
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

  Widget _buildMenuCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.screenWidth * 0.03,
          vertical: AppSizes.screenWidth * 0.02,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: AppSizes.isTablet ? 50 : 40,
              color: color,
            ),
            SizedBox(height: AppSizes.smallSpacing / 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSizes.isTablet ? 16 : 12,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}