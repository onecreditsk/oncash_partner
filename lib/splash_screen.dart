import 'package:oncash_partner/utils/common_import.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  static const Duration splashDuration = Duration(seconds: 2);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.8, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();

    Timer(splashDuration, _navigateToNextScreen);
  }

  void _navigateToNextScreen() {
    /// 🚫 Not logged in → Login
    if (!SessionStorage.isLoggedIn) {
      Get.offAllNamed('/login');
      return;
    }

    /// 🔐 Logged in + MPIN exists → ALWAYS Enter MPIN
    if (SessionStorage.key == "true") {
      Get.offAllNamed(
        '/mpin_screen',
        arguments: 'token', // enter MPIN
      );
      return;
    }

    /// 🆕 Logged in but MPIN not created
    Get.offAllNamed(
      '/mpin_screen',
      arguments: 'token', // create MPIN
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Image.asset(
               "assets/icon/oncash_logo.png",
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.error_outline,
                  size: 60,
                  color: Colors.red,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
