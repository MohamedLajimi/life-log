import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class CustomTextField extends StatelessWidget {
  final String? initialValue;
  final TextEditingController? controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final Function(String?)? onChanged;
  final int maxLines;
  final int? minLines;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final TextAlign textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? style;
  final InputDecoration? decoration;
  final FocusNode? focusNode;
  final bool obscureText;
  final int? maxLength;
  final Function(String)? onSubmitted;

  const CustomTextField({
    super.key,
    this.initialValue,
    this.controller,
    this.hintText,
    this.validator,
    this.onChanged,
    this.maxLines = 1,
    this.minLines,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.textAlign = TextAlign.start,
    this.inputFormatters,
    this.style,
    this.decoration,
    this.focusNode,
    this.obscureText = false,
    this.maxLength,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      controller: controller,
      focusNode: focusNode,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      obscureText: obscureText,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      keyboardType: keyboardType,
      textAlign: textAlign,
      inputFormatters: inputFormatters,
      style:
          style ??
          TextStyle(color: context.colorScheme.onSurface, fontSize: 14),
      cursorColor: context.colorScheme.primary,
      decoration:
          decoration ??
          InputDecoration(
            hintText: hintText,
            counterText: '',
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: context.colorScheme.onSurfaceVariant)
                : null,
          ),
      validator:
          validator ??
          (value) {
            if (value == null || value.trim().isEmpty) {
              return 'field_required'.tr();
            }
            return null;
          },
    );
  }
}
