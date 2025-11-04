import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';

class CustomRadioWidget<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final String label;
  final ValueChanged<T?>? onChanged;
  final Color? activeColor;
  final Color? labelColor;
  final double spacing;
  final MainAxisAlignment alignment;

  const CustomRadioWidget({
    super.key,
    required this.value,
    required this.groupValue,
    required this.label,
    this.onChanged,
    this.activeColor,
    this.labelColor,
    this.spacing = 4.0,
    this.alignment = MainAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: alignment,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Radio<T>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: activeColor,
          materialTapTargetSize:
              MaterialTapTargetSize.shrinkWrap, 
          visualDensity:
              VisualDensity.compact, 
        ),
        SizedBox(width: spacing),
        Flexible(
          child: B3Medium(
            text: label,
            color: labelColor ?? AppColors.brandNeutral900,
          ),
        ),
      ],
    );
  }
}

class CustomRadioGroupWidget<T> extends StatelessWidget {
  final String? title;
  final T? groupValue;
  final List<RadioOption<T>> options;
  final ValueChanged<T?>? onChanged;
  final bool isRequired;
  final Widget? infoIcon;
  final Color? activeColor;
  final Color? labelColor;
  final Color? titleColor;
  final double spacing;
  final Axis direction;
  final MainAxisAlignment alignment;

  const CustomRadioGroupWidget({
    super.key,
    this.title,
    required this.groupValue,
    required this.options,
    this.onChanged,
    this.isRequired = false,
    this.infoIcon,
    this.activeColor,
    this.labelColor,
    this.titleColor,
    this.spacing = 4.0,
    this.direction = Axis.vertical,
    this.alignment = MainAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null && title!.isNotEmpty) ...[
          Row(
            children: [
              B3Medium(
                text: isRequired ? '$title*' : title!,
                color: titleColor ?? AppColors.brandNeutral900,
              ),
              if (infoIcon != null) ...[
                const SizedBox(width: 6),
                infoIcon!,
              ],
            ],
          ),
          const SizedBox(height: 8),
        ],

        if (direction == Axis.vertical)
          ...options.map((option) => CustomRadioWidget<T>(
                value: option.value,
                groupValue: groupValue,
                label: option.label,
                onChanged: onChanged,
                activeColor: activeColor,
                labelColor: labelColor,
                spacing: spacing,
                alignment: alignment,
              ))
        else
          Row(
            children: options
                .map((option) => Expanded(
                      child: CustomRadioWidget<T>(
                        value: option.value,
                        groupValue: groupValue,
                        label: option.label,
                        onChanged: onChanged,
                        activeColor: activeColor,
                        labelColor: labelColor,
                        spacing: spacing,
                        alignment: alignment,
                      ),
                    ))
                .toList(),
          ),
      ],
    );
  }
}

class RadioOption<T> {
  final T value;
  final String label;

  const RadioOption({
    required this.value,
    required this.label,
  });
}
