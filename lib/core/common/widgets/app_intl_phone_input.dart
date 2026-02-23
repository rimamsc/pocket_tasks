import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

import '../../theme/app_colors.dart';

/// International phone number input widget with country code selector
/// Uses intl_phone_field package for country selection
class AppIntlPhoneInput extends StatefulWidget {
  const AppIntlPhoneInput({
    this.controller,
    this.hintText,
    this.labelText,
    this.initialValue,
    this.countryCode = 'NG',
    this.onChanged,
    this.validator,
    this.autoFocus = false,
    this.enabled = true,
    this.textInputAction,
    this.backgroundColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
    this.focusedBorderColor,
    this.labelColor,
    this.inputFormatters,
    super.key,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? initialValue;
  final String countryCode;
  final void Function(PhoneNumber)? onChanged;
  final String? Function(PhoneNumber?)? validator;
  final bool autoFocus;
  final bool enabled;
  final TextInputAction? textInputAction;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? labelColor;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<AppIntlPhoneInput> createState() => _AppIntlPhoneInputState();
}

class _AppIntlPhoneInputState extends State<AppIntlPhoneInput> {
  late FocusNode _focusNode;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _controller = widget.controller ?? TextEditingController();

    if (widget.initialValue != null) {
      _controller.text = widget.initialValue!;
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color effectiveBackgroundColor = widget.backgroundColor ?? AppColors.inputBackground;
    final Color effectiveBorderColor = widget.borderColor ?? AppColors.inputBorder;
    final Color effectiveFocusedBorderColor = widget.focusedBorderColor ?? AppColors.inputBorderFocused;
    final Color effectiveTextColor = widget.textColor ?? AppColors.textPrimary;
    final Color effectiveHintColor = widget.hintColor ?? AppColors.textSecondary;
    final Color effectiveLabelColor = widget.labelColor ?? AppColors.textPrimary;

    return IgnorePointer(
      ignoring: !widget.enabled,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: widget.enabled ? 1.0 : 0.5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (widget.labelText != null) ...<Widget>[
              Text(
                widget.labelText!,
                style: TextStyle(
                  color: effectiveLabelColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
            ],
            IntlPhoneField(
              controller: _controller,
              focusNode: _focusNode,
              initialCountryCode: widget.countryCode,
              autofocus: widget.autoFocus,
              textInputAction: widget.textInputAction,
              disableLengthCheck: true,
              inputFormatters: widget.inputFormatters,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: effectiveTextColor,
                fontSize: 16,
              ),
              dropdownTextStyle: TextStyle(
                fontWeight: FontWeight.w500,
                color: effectiveTextColor,
                fontSize: 16,
              ),
              dropdownIcon: Icon(
                Icons.arrow_drop_down,
                color: effectiveTextColor,
              ),
              flagsButtonPadding: const EdgeInsets.only(left: 16),
              cursorColor: effectiveTextColor,
              onChanged: widget.onChanged,
              validator: widget.validator,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: effectiveHintColor,
                  fontSize: 16,
                ),
                filled: true,
                fillColor: effectiveBackgroundColor,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: effectiveBorderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: effectiveBorderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: effectiveFocusedBorderColor, width: 1.5),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.danger),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
