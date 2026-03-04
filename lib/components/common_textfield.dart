import 'package:oncash_partner/utils/common_import.dart';

class CommonTextField extends StatelessWidget {
  const CommonTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.autofocus = false,
    this.focusNode,
    this.textStyle,
    this.contentPadding,
    this.borderRadius = 12.0,
    this.fillColor = Colors.white,
    this.elevation = 0.0,
    this.shadowColor,
    this.errorText,
    this.helperText,
    this.inputFormatters,
    this.prefix,
    this.isPrefixRow = false,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool readOnly;
  final int maxLines;
  final int? minLines;
  final int? maxLength;
  final bool autofocus;
  final FocusNode? focusNode;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? contentPadding;
  final double borderRadius;
  final Color fillColor;
  final double elevation;
  final Color? shadowColor;
  final String? errorText;
  final String? helperText;
  final Widget? prefix;
  final bool isPrefixRow;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    final InputDecoration decoration = InputDecoration(
      prefix: prefix,
      hintText: hintText,
      labelText: labelText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: false, // Background handled by Container below
      errorText: errorText,
      helperText: helperText,
      contentPadding:
          contentPadding ??
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      hintStyle: textStyle ?? const TextStyle(fontSize: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(
          color: Theme.of(context).primaryColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
    );

    final Widget textField = TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      enabled: enabled,
      readOnly: readOnly,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      autofocus: autofocus,
      focusNode: focusNode,
      inputFormatters: inputFormatters,
      style: textStyle ?? const TextStyle(fontSize: 16),
      decoration: decoration,
    );

    return Container(
      width: MediaQuery.of(context).size.width > 700 ?   MediaQuery.of(context).size.width * 0.50 :double.infinity,
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: elevation > 0
            ? [
                BoxShadow(
                  color: (shadowColor ?? Colors.grey).withOpacity(
                    0.3,
                  ), // Slightly higher opacity for better visibility on all sides
                  offset: const Offset(
                    0,
                    0,
                  ), // Center → uniform shadow/ glow on ALL 4 sides (top, bottom, left, right)
                  blurRadius:
                      elevation * 1.0, // Scales with your elevation value
                  spreadRadius:
                      elevation * 0.1, // Soft expansion around the field
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: textField,
      ),
    );
  }
}
