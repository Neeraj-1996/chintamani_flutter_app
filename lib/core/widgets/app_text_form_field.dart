import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_fonts.dart';
import 'app_field_label.dart';

class AppTextFormField extends StatefulWidget {
  const AppTextFormField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.icon,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.validator,
    this.maxLength,
    this.obscureText = false,
    this.suffixIcon,
    this.onChanged,
    this.readOnly = false,
    this.isRequired = true,
    this.keyboardTypeBuilder,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final IconData? icon;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final String? Function(String?)? validator;
  final int? maxLength;
  final bool obscureText;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final bool isRequired;
  final TextInputType Function(String value)? keyboardTypeBuilder;

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  TextInputType? _effectiveKeyboardType;

  @override
  void initState() {
    super.initState();
    _effectiveKeyboardType = _resolveKeyboardType(
      widget.controller?.text ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant AppTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller ||
        oldWidget.keyboardTypeBuilder != widget.keyboardTypeBuilder ||
        oldWidget.keyboardType != widget.keyboardType) {
      _effectiveKeyboardType = _resolveKeyboardType(
        widget.controller?.text ?? '',
      );
    }
  }

  TextInputType? _resolveKeyboardType(String value) {
    final builder = widget.keyboardTypeBuilder;
    if (builder != null) return builder(value);
    return widget.keyboardType;
  }

  void _handleChanged(String value) {
    final builder = widget.keyboardTypeBuilder;
    if (builder != null) {
      final nextType = builder(value);
      if (nextType != _effectiveKeyboardType) {
        setState(() => _effectiveKeyboardType = nextType);
      }
    }
    widget.onChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(
      AppDimensions.width(context, 13),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(label: widget.label, isRequired: widget.isRequired),
        SizedBox(height: AppDimensions.height(context, 9)),
        TextFormField(
          controller: widget.controller,
          keyboardType: _effectiveKeyboardType,
          textCapitalization: widget.textCapitalization,
          obscureText: widget.obscureText,
          maxLength: widget.maxLength,
          readOnly: widget.readOnly,
          onChanged: _handleChanged,
          validator: widget.validator,
          style: TextStyle(
            fontFamily: AppFonts.family,
            fontSize: AppDimensions.fontSize(context, 15),
            color: AppColors.darkText,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(
              fontFamily: AppFonts.family,
              fontSize: AppDimensions.fontSize(context, 15),
              color: AppColors.secondaryText,
            ),
            prefixIcon: widget.icon == null
                ? null
                : Icon(widget.icon, color: AppColors.secondaryText, size: 21),
            suffixIcon: widget.suffixIcon,
            filled: true,
            fillColor: AppColors.lightblue.withValues(alpha: 0.45),
            counterText: '',
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 10),
              vertical: AppDimensions.height(context, 10),
            ),
            border: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(
                color: AppColors.borderColor,
                width: 1.2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(
                color: AppColors.blueChinta,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
