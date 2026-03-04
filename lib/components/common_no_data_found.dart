
import 'package:oncash_partner/utils/common_import.dart';

class AppCommonNoDataFound extends StatefulWidget {
  final double height;
  final double width;
  final bool withText;

  const AppCommonNoDataFound({
    super.key,
    required this.height,
    required this.width,
    this.withText = true, // Made optional with default true for convenience
  });

  @override
  State<AppCommonNoDataFound> createState() => _AppCommonNoDataFoundState();
}

class _AppCommonNoDataFoundState extends State<AppCommonNoDataFound>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Scale animation for the image (elastic bounce-in effect)
    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    // Opacity animation for the whole content (slightly delayed for text)
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    // Start the animation when the widget appears
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ScaleTransition(
            scale: _scaleAnimation,
            child: Center(
              child: Lottie.asset(
                'assets/empty.json',
                height: widget.height,
                width: widget.width,
                repeat: true,
              )
            ),
          ),
          if (widget.withText)
            CommonText(
              "No Data Found",
              // Optional: customize style if CommonText supports it
              style: TextStyle(fontSize: 18, color: Colors.grey[600],fontWeight: FontWeight.w500),
            ),
        ],
      ),
    );
  }
}