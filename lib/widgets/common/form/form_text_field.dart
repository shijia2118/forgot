import 'package:check_off/constants/app_colors.dart';
import 'package:check_off/themes/app_text_field_theme.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/wiz_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class FormTextField extends StatefulWidget {
  const FormTextField({
    super.key,
    required this.name,
    this.fieldKey,
    this.obscure = false,
    this.label = '',
    this.hint,
    this.hintStyle,
    this.initialValue,
    this.onSaved,
    this.onChanged,
    this.onTap,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.inputType,
    this.inputAction = TextInputAction.next,
    this.focusNode,
    this.suffixIcon,
    this.suffix,
    this.prefix,
    this.prefixIcon,
    this.validator,
    this.mandatory,
    this.autofocus = false,
    this.passwordValidation = false,
    this.autovalidateMode,
    this.maxLines = 1,
    this.minLines,
    this.controller,
    this.inputFormatters,
    this.maxLength = 255,
    this.enabled = true,
    this.buildCounter,
    this.collapsed = false,
    this.contentPadding,
    this.scrollController,
    this.showCounter = false,
    this.errorText,
    this.autocorrect = true,
    this.valueTransformer,
    this.borderColor,
    this.readOnly = false,
    this.errorTextLevel,
    this.prefixIconConstraints,
  });

  final void Function(String?)? onSaved;
  final void Function(String?)? onChanged;
  final void Function()? onTap;
  final void Function(String?)? onFieldSubmitted;
  final void Function()? onEditingComplete;
  final String? Function(String?)? validator;
  final dynamic Function(String?)? valueTransformer;
  final bool autofocus;
  final AutovalidateMode? autovalidateMode;
  final InputCounterWidgetBuilder? buildCounter;
  final bool collapsed;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final bool enabled;
  final GlobalKey? fieldKey;
  final FocusNode? focusNode;
  final String? hint;
  final TextStyle? hintStyle;
  final String? initialValue;
  final TextInputAction? inputAction;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? inputType;
  final String? label;
  final bool? mandatory;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final String name;
  final bool obscure;
  final bool? passwordValidation;
  final Widget? prefix;
  final Widget? prefixIcon;
  final ScrollController? scrollController;
  final Widget? suffix;
  final Widget? suffixIcon;
  final bool showCounter;
  final String? errorText;
  final bool autocorrect;
  final Color? borderColor;
  final bool readOnly;
  final int? errorTextLevel;
  final BoxConstraints? prefixIconConstraints;

  @override
  State<FormTextField> createState() => _FormTextFieldState();
}

class _FormTextFieldState extends State<FormTextField> {
  FormFieldValidator<String?> passwordValidator() {
    return (String? valueCandidate) {
      if (valueCandidate == null || valueCandidate.isEmpty) {
        return 'form.required'.tr;
      }

      final letterRegex = RegExp(r'^[\s\S]*[a-zA-Z]+[\s\S]*$');
      final numberRegex = RegExp(r'^[\s\S]*[0-9]+[\s\S]*$');
      final results = <String>[];

      final isLengthOk = valueCandidate.length >= 8;
      if (!isLengthOk) {
        results.add('${'form.error.password-length'.tr}\n');
      }

      final letterValid = letterRegex.hasMatch(valueCandidate);
      final numberValid = numberRegex.hasMatch(valueCandidate);

      if (!letterValid) {
        results.add('${'form.contains-at-least-one-letter'.tr}\n');
      }

      if (!numberValid) {
        results.add('${'form.contains-at-least-one-number'.tr}\n');
      }

      if (results.isNotEmpty) {
        return results.join('\n');
      }

      return null;
    };
  }

  @override
  Widget build(BuildContext context) {
    final fontSizes = WizConfig.of(context).fontSizes;

    final decoration = AppTextFieldTheme.borderdTextInputDecoration.copyWith(
      alignLabelWithHint: true,
      labelText: widget.label,
      hintText: widget.hint,
      prefix: widget.prefix,
      prefixIcon: widget.prefixIcon,
      prefixIconConstraints: widget.prefixIconConstraints,
      suffix: widget.suffix,
      suffixIcon: widget.suffixIcon,
      isCollapsed: widget.collapsed,
      contentPadding:
          widget.contentPadding ??
          AppTextFieldTheme.borderdTextInputDecoration.contentPadding,
      labelStyle: WidgetStateTextStyle.resolveWith((Set<WidgetState> states) {
        final defaultColor =
            AppTextFieldTheme.borderdTextInputDecoration.labelStyle?.color;

        final color = states.contains(WidgetState.error)
            ? AppColors.grey
            : defaultColor;

        return AppTextFieldTheme.borderdTextInputDecoration.labelStyle!
            .copyWith(color: color);
      }),

      floatingLabelStyle: WidgetStateTextStyle.resolveWith((
        Set<WidgetState> states,
      ) {
        final defaultColor = AppTextFieldTheme
            .borderdTextInputDecoration
            .floatingLabelStyle
            ?.color;

        var color = states.contains(WidgetState.error)
            ? AppColors.red
            : defaultColor;

        if (states.contains(WidgetState.focused) &&
            !states.contains(WidgetState.error)) {
          color = AppColors.primary;
        }

        return AppTextFieldTheme.borderdTextInputDecoration.floatingLabelStyle!
            .copyWith(color: color);
      }),
      enabledBorder: widget.borderColor != null
          ? AppTextFieldTheme.borderdTextInputDecoration.enabledBorder!
                .copyWith(
                  borderSide: BorderSide(width: 2, color: widget.borderColor!),
                )
          : AppTextFieldTheme.borderdTextInputDecoration.enabledBorder,
      fillColor: widget.enabled
          ? AppTextFieldTheme.borderdTextInputDecoration.fillColor
          : AppColors.chatSkeleton,
      errorStyle: TextStyle(
        color: AppColors.red,
        decorationColor: AppColors.red,
        fontSize: WizConfig.of(context).fontSizes[widget.errorTextLevel ?? 5],
        height: 0.75.spMin,
      ),
    );

    final validator = widget.validator;

    return Stack(
      children: [
        FormBuilderTextField(
          controller: widget.controller,
          name: widget.name,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          autocorrect: widget.autocorrect,
          decoration: decoration,
          initialValue: widget.initialValue,
          validator: FormBuilderValidators.compose([
            if (widget.mandatory == true)
              FormBuilderValidators.required(
                errorText: widget.errorText ?? 'form.required'.tr,
              ),
            ?validator,
            if (widget.passwordValidation == true) passwordValidator(),
          ]),
          onTap: widget.onTap,
          onChanged: widget.onChanged,
          onEditingComplete: widget.onEditingComplete,
          keyboardType: widget.inputType,
          obscureText: widget.obscure,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          textInputAction: widget.inputAction,
          maxLength: widget.maxLength,
          inputFormatters: widget.inputFormatters,
          style: TextStyle(
            fontSize: fontSizes[5],
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
          valueTransformer: widget.valueTransformer,
          autofocus: widget.autofocus,
          buildCounter:
              (
                context, {
                required currentLength,
                required isFocused,
                maxLength,
              }) {
                if (!widget.showCounter) return null;

                return BaseText(
                  '$currentLength/$maxLength',
                  level: 6,
                  color: AppColors.grey,
                );
              },
        ),
      ],
    );
  }
}
