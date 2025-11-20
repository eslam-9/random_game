import 'package:flutter/material.dart';

class CustomTextFieldPro extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final String? hint;
  final bool obscure;
  final Widget? prefix;
  final Widget? suffix;
  final VoidCallback? onSuffixTap;
  final TextInputType keyboardType;
  final bool enabled;
  final bool readOnly;
  final int maxLines;
  final String? Function(String?)? validator;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final double borderRadius;
  final Color? fillColor;
  final EdgeInsets padding;

  const CustomTextFieldPro({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.obscure = false,
    this.prefix,
    this.suffix,
    this.onSuffixTap,
    this.keyboardType = TextInputType.text,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.validator,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.borderRadius = 12,
    this.fillColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return TextFormField(
      controller: controller,
      obscureText: obscure,
      enabled: enabled,
      readOnly: readOnly,
      keyboardType: keyboardType,
      maxLines: obscure ? 1 : maxLines,
      validator: validator,
      style: textStyle ?? theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle:
            labelStyle ??
            TextStyle(
              color: enabled
                  ? colorScheme.onSurfaceVariant
                  : colorScheme.onSurfaceVariant.withOpacity(0.4),
            ),
        hintStyle:
            hintStyle ??
            TextStyle(color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
        filled: true,
        fillColor: fillColor ?? colorScheme.surfaceContainerHighest,
        contentPadding: padding,
        prefixIcon: prefix,
        suffixIcon: suffix != null
            ? GestureDetector(
                onTap: onSuffixTap,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: suffix,
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withOpacity(0.3),
          ),
        ),
      ),
    );
  }
}
