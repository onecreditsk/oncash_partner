
import 'package:flutter/cupertino.dart';
import 'package:oncash_partner/utils/common_import.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? userName;
  final bool showNotifications;
  final bool showMenu;
  final bool showLogo;
  final bool showBackButton;
  final String? rating;

  const HomeAppBar({
    super.key,
    this.title,
    this.userName,
    this.rating,
    this.showNotifications = true,
    this.showMenu = true,
    this.showLogo = false,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryColor,
      elevation: 0,
      centerTitle: true,
      leading: showBackButton
          ? InkWell(
              onTap: () => Get.back(),
              child: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.textGrey,
              ),
            )
          : null,
      flexibleSpace: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20), // Extra top space
              Row(
                children: [
                  if (showLogo)
                    Image.asset('assets/icon/oncash_logo.png', height: 35),
                ],
              ),
              const SizedBox(height: 12),
              if (title != null)
                Text(
                  title!,
                  style: const TextStyle(
                    fontSize: 18,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              if (userName != null) ...[
                const SizedBox(height: 4),
                Text(
                  userName!,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (showMenu)
          Container(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondaryColor,
            ),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Text(
                    rating ?? '0.0',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Positioned(
                  top: -2,
                  right: -4,
                  child: Icon(
                    CupertinoIcons.star_fill,
                    color: AppColors.yellowColor,
                    size: 12,
                  ),
                ),
              ],
            ),
          ),
        if (showNotifications)
          InkWell(
            onTap: () {
              HomeController.to.notificationDelete();
              Get.toNamed('/notification_screen');
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: CustomNetworkImage(
                imageUrl: HomeController.to.isShowRedDot.value == false
                    ? 'https://oncash.in/media/partner-app/notification-empty.png'
                    : "https://oncash.in/media/partner-app/notification.png",
                height: 30,
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(100); // Taller AppBar
}

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String? leadsTitle;
  final int leadsCount;
  final bool showNotificationWithDot;
  final bool showBackButton;
  final bool toHome;
  final VoidCallback? onBack;
  final List<Widget>? customActions;

  const CommonAppBar({
    super.key,
    this.title,
    this.leadsTitle,
    this.leadsCount = 0,
    this.showNotificationWithDot = false,
    this.showBackButton = false,
    this.toHome = false,
    this.customActions,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasLeads = leadsTitle != null;

    return AppBar(
      backgroundColor: AppColors.primaryColor,
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leading: showBackButton
          ? Padding(
              padding: const EdgeInsets.all(10.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(30),
                onTap: () {
                  if (toHome) {
                    HomeController.to.getDashboard();
                    BottomNavController.to.changeIndex(0);
                    Get.offAllNamed('/nav_bar');
                  } else {
                    onBack ?? Get.back();
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.textGrey,
                      size: 15,
                    ),
                  ),
                ),
              ),
            )
          : null,
      flexibleSpace: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  if (hasLeads)
                    Center(
                      child: Text(
                        title!,
                        style: const TextStyle(
                          fontSize: 18,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  // if (hasLeads && leadsCount > 0) ...[
                  //   const SizedBox(height: 12),
                  //   Container(
                  //     height: 1.5,
                  //     width: double.infinity,
                  //     color: AppColors.teritaryGreenColor,
                  //   ),
                  //   const SizedBox(height: 8),
                  //   Padding(
                  //     padding: const EdgeInsets.only(left: 8.0),
                  //     child: Text(
                  //       "$leadsTitle - $leadsCount",
                  //       style: const TextStyle(
                  //         fontSize: 12,
                  //         color: AppColors.whiteColor,
                  //         fontWeight: FontWeight.w500,
                  //       ),
                  //     ),
                  //   ),
                  // ],
                  if (!hasLeads && title != null)
                    Center(
                      child: Text(
                        title!,
                        style: const TextStyle(
                          fontSize: 18,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
      actions:
          customActions ??
          [
            if (showNotificationWithDot)
              InkWell(
                onTap: () {
                  HomeController.to.notificationDelete();
                  Get.toNamed('/notification_screen');
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: CustomNetworkImage(
                    imageUrl: HomeController.to.isShowRedDot.value == false
                        ? 'https://oncash.in/media/partner-app/notification-empty.png'
                        : "https://oncash.in/media/partner-app/notification.png",
                    height: 25,
                  ),
                ),
              ),
            SizedBox(width: 10),
          ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight( 60);
}
