import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme_config.dart';
import '../../theme/app_typography.dart';
import 'app_border_radius.dart';
import 'app_spacing.dart';

/// A customizable text input field with label, validation, and various options
class AppTextInput extends StatefulWidget {
  const AppTextInput({
    this.controller,
    this.labelText,
    this.hintText,
    this.errorText,
    this.helperText,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.initialValue,
    this.textInputType,
    this.textInputAction,
    this.obscureText = false,
    this.showObscureTextToggle = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.autofocus = false,
    this.focusNode,
    this.inputFormatters,
    this.backgroundColor,
    this.onTap,
    this.labelColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
    this.focusedBorderColor,
    this.cursorColor,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    super.key,
  });

  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? errorText;
  final String? helperText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;
  final String? initialValue;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool showObscureTextToggle;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool autofocus;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final Color? labelColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? cursorColor;
  final AutovalidateMode autovalidateMode;

  @override
  State<AppTextInput> createState() => _AppTextInputState();
}

class _AppTextInputState extends State<AppTextInput> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    final Color effectiveBackgroundColor = widget.backgroundColor ?? theme.inputBackgroundColor;
    final Color effectiveTextColor = widget.textColor ?? theme.bodyTextColor;
    final Color effectiveLabelColor = widget.labelColor ?? theme.bodyTextColor;
    final Color effectiveHintColor = widget.hintColor ?? theme.captionColor;
    final Color effectiveBorderColor = widget.borderColor ?? theme.inputBorderColor;
    final Color effectiveFocusedBorderColor = widget.focusedBorderColor ?? theme.accentColor;
    final Color effectiveCursorColor = widget.cursorColor ?? theme.accentColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (widget.labelText != null) ...<Widget>[
          Text(
            widget.labelText!,
            style: TextStyle(
              fontSize: AppFontSizes.body2,
              fontWeight: FontWeight.w500,
              color: effectiveLabelColor,
            ),
          ),
          const AppSpacing(v: 8),
        ],
        TextFormField(
          controller: widget.controller,
          initialValue: widget.controller == null ? widget.initialValue : null,
          keyboardType: widget.textInputType,
          textInputAction: widget.textInputAction,
          obscureText: _obscureText,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          maxLines: widget.obscureText ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          autofocus: widget.autofocus,
          focusNode: widget.focusNode,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
          validator: widget.validator,
          autovalidateMode: widget.autovalidateMode,
          onTap: widget.onTap,
          cursorColor: effectiveCursorColor,
          style: TextStyle(fontSize: AppFontSizes.body1, color: effectiveTextColor),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(color: effectiveHintColor),
            errorText: widget.errorText,
            helperText: widget.helperText,
            filled: true,
            fillColor: effectiveBackgroundColor,
            errorMaxLines: 2,
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.showObscureTextToggle
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: effectiveHintColor,
                      size: 20,
                    ),
                    onPressed: _toggleObscureText,
                  )
                : widget.suffixIcon,
            border: OutlineInputBorder(
              borderRadius: AppBorderRadius.input,
              borderSide: BorderSide(color: effectiveBorderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.input,
              borderSide: BorderSide(color: effectiveBorderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.input,
              borderSide: BorderSide(color: effectiveFocusedBorderColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.input,
              borderSide: const BorderSide(color: AppColors.inputError),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.input,
              borderSide: const BorderSide(color: AppColors.inputError, width: 1.5),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.input,
              borderSide: BorderSide(color: effectiveBorderColor.withValues(alpha: 0.5)),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }
}

/// Phone number input with country code prefix
class AppPhoneInput extends StatelessWidget {
  const AppPhoneInput({
    this.controller,
    this.labelText,
    this.hintText,
    this.onChanged,
    this.validator,
    this.countryCode = '+234',
    this.enabled = true,
    this.backgroundColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
    this.focusedBorderColor,
    this.labelColor,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    super.key,
  });

  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final String countryCode;
  final bool enabled;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? labelColor;
  final AutovalidateMode autovalidateMode;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    final Color effectiveBackgroundColor = backgroundColor ?? theme.inputBackgroundColor;
    final Color effectiveTextColor = textColor ?? theme.bodyTextColor;
    final Color effectiveHintColor = hintColor ?? theme.captionColor;
    final Color effectiveBorderColor = borderColor ?? theme.inputBorderColor;
    final Color effectiveFocusedBorderColor = focusedBorderColor ?? theme.accentColor;
    final Color effectiveLabelColor = labelColor ?? theme.bodyTextColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (labelText != null) ...<Widget>[
          Text(
            labelText!,
            style: TextStyle(fontSize: AppFontSizes.body2, fontWeight: FontWeight.w500, color: effectiveLabelColor),
          ),
          const AppSpacing(v: 8),
        ],
        Row(
          children: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: effectiveBackgroundColor,
                border: Border.all(color: effectiveBorderColor),
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    countryCode,
                    style: TextStyle(fontSize: AppFontSizes.body1, color: effectiveTextColor),
                  ),
                  const AppSpacing(h: 4),
                  Icon(Icons.keyboard_arrow_down, size: 20, color: effectiveHintColor),
                ],
              ),
            ),
            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType: TextInputType.phone,
                enabled: enabled,
                onChanged: onChanged,
                validator: validator,
                autovalidateMode: autovalidateMode,
                inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                cursorColor: theme.accentColor,
                style: TextStyle(fontSize: AppFontSizes.body1, color: effectiveTextColor),
                decoration: InputDecoration(
                  hintText: hintText ?? 'Insert Phone Number',
                  hintStyle: TextStyle(color: effectiveHintColor),
                  filled: true,
                  fillColor: effectiveBackgroundColor,
                  border: OutlineInputBorder(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                    borderSide: BorderSide(color: effectiveBorderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                    borderSide: BorderSide(color: effectiveBorderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                    borderSide: BorderSide(color: effectiveFocusedBorderColor, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
