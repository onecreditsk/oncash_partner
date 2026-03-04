import 'package:get/get.dart';
import 'package:oncash_partner/utils/common_import.dart';

class BottomNavController extends GetxController {
  static BottomNavController get to => Get.find();

  final RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    if (index >= 0 && index < 4) {
      selectedIndex.value = index;
    }
  }
}

class BottomNavBar extends StatefulWidget {
  final int initialIndex;

  const BottomNavBar({super.key, this.initialIndex = 0});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late final PageController _pageController;

  final List<Widget> _pages = [
    const HomeScreen(),
    const LeadsScreen(),
    const HistoryScreen(),
    const ProfileMenuScreen(),
  ];

  final List<String> activeIconPaths = [
    'assets/icon/home_vendor_selected.png',
    'assets/icon/briefcase_selected.png',
    'assets/icon/notebook_selected.png',
    'assets/icon/profile_selected.png',
  ];

  final List<String> inactiveIconPaths = [
    'assets/icon/home_vendor.png',
    'assets/icon/briefcase_unselected.png',
    'assets/icon/notebook_unselect.png',
    'assets/icon/profile_unselected.png',
  ];

  @override
  void initState() {
    super.initState();

    // Register controller only if not already registered
    if (!Get.isRegistered<BottomNavController>()) {
      Get.put(BottomNavController(), permanent: true);
    }

    final controller = BottomNavController.to;

    // Initialize PageController with the desired initial page
    _pageController = PageController(initialPage: widget.initialIndex);

    // Listen to external changes (safe – ever doesn't trigger during build)
    ever(controller.selectedIndex, (int index) {
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
        );
      }
    });

    // Defer the initial index assignment to after the first frame
    // This prevents "setState() or markNeedsBuild() called during build"
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.selectedIndex.value = widget.initialIndex;
    });

    HomeController.to.getDashboard();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    BottomNavController.to.changeIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final orientation = MediaQuery.of(context).orientation;
    final isTablet = screenWidth > 700;

    final iconSize = isTablet ? 32.0 : 25.0;
    final barHeight = isTablet ? 75.0 : (orientation == Orientation.landscape ? 65.0 : 50.0);

    return SafeArea(
      top: false,
      left: false,
      right: false,
      bottom: true,
      child: Scaffold(
        extendBody: true,
        backgroundColor: AppColors.whiteColor,
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: _pageController,
          children: _pages,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 20.0,
                spreadRadius: 0,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: Obx(() {
            final controller = BottomNavController.to;
            final currentIndex = controller.selectedIndex.value;

            return CurvedNavigationBar(
              index: currentIndex,
              height: barHeight,
              items: List.generate(4, (index) {
                return Image.asset(
                  currentIndex == index ? activeIconPaths[index] : inactiveIconPaths[index],
                  width: iconSize,
                  height: iconSize,
                  fit: BoxFit.contain,
                  color: currentIndex == index ? AppColors.primaryColor : AppColors.sandalColor,
                );
              }),
              color: AppColors.primaryColor,
              buttonBackgroundColor: AppColors.whiteColor,
              backgroundColor: Colors.transparent,
              animationCurve: Curves.easeInOut,
              animationDuration: const Duration(milliseconds: 350),
              onTap: _onItemTapped,
            );
          }),
        ),
      ),
    );
  }
}