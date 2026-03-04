import 'package:oncash_partner/utils/common_import.dart';
class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.onPressed,
    this.child,
    this.text,
    this.color, // Background color
    this.foregroundColor, // Text/icon color
    this.disabledColor,
    this.disabledForegroundColor,
    this.shadowColor,
    this.elevation = 0.0,
    this.pressedElevation = 8.0, // Elevation when pressed
    this.borderRadius = 12.0,
    this.padding,
    this.minimumSize,
    this.fixedSize,
    this.isLoading = false,
    this.loadingColor,
    this.icon,
    this.textStyle,
    this.borderSide,
    this.enabled = true,
  }) : assert(child != null || text != null || icon != null,
  'Provide at least one of child, text, or icon');

  final VoidCallback? onPressed;
  final Widget? child;
  final String? text;
  final Widget? icon;
  final Color? color;
  final Color? foregroundColor;
  final Color? disabledColor;
  final Color? disabledForegroundColor;
  final Color? shadowColor;
  final double elevation;
  final double pressedElevation;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final Size? minimumSize;
  final Size? fixedSize;
  final bool isLoading;
  final Color? loadingColor;
  final TextStyle? textStyle;
  final BorderSide? borderSide;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = enabled && onPressed != null && !isLoading;

    Widget buttonChild;
    if (isLoading) {
      buttonChild = SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            loadingColor ?? foregroundColor ?? Colors.white,
          ),
        ),
      );
    } else if (child != null) {
      buttonChild = child!;
    } else if (text != null && icon != null) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          const SizedBox(width: 4),
          Text(text!, style: textStyle),
        ],
      );
    } else if (text != null) {
      buttonChild = Text(text!, style: textStyle);
    } else {
      buttonChild = icon!;
    }
    return SizedBox(
      width: MediaQuery.of(context).size.width > 700 ?   MediaQuery.of(context).size.width * 0.50 : double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: disabledColor,
          disabledForegroundColor: disabledForegroundColor,
          shadowColor: shadowColor,
          elevation: elevation,
          surfaceTintColor:AppColors.secondaryColor,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          fixedSize: fixedSize,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: borderSide ?? BorderSide.none,
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.all(AppColors.splashColor),
        ),
        child: buttonChild,
      ),
    );
  }
}