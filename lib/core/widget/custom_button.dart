import 'package:flutter/material.dart';

class CustomButtonPro extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final double? height;
  final double? width;
  final Color? color;
  final Color? textColor;
  final Color? disabledColor;
  final double borderRadius;
  final EdgeInsets padding;
  final Widget? icon;
  final TextStyle? textStyle;
  final bool fullWidth;

  const CustomButtonPro({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.height,
    this.width,
    this.color,
    this.textColor,
    this.disabledColor,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
    this.icon,
    this.textStyle,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveColor = color ?? theme.primaryColor;
    final effectiveTextColor = textColor ?? Colors.white;
    final effectiveDisabledColor =
        disabledColor ?? effectiveColor.withOpacity(0.5);

    final bool disabled = isDisabled || isLoading || onPressed == null;

    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: height,
      child: ElevatedButton(
        onPressed: disabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: disabled ? effectiveDisabledColor : effectiveColor,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: disabled ? 0 : 3,
        ),
        child: isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[icon!, const SizedBox(width: 8)],
                  Text(
                    text,
                    style:
                        textStyle ??
                        theme.textTheme.titleMedium!.copyWith(
                          color: effectiveTextColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
      ),
    );
  }
}
