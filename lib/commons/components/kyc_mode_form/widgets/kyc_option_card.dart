import 'package:em_signer_flutter/commons/components/checkbox/app/views/simple_custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class OptionCardWidget extends StatelessWidget {
  final String id;
  final String title;
  final String description;
  final String? selectedValue;
  final ValueChanged<String> onSelectionChanged;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? descriptionColor;
  final double? descriptionFontSize;

  const OptionCardWidget({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.selectedValue,
    required this.onSelectionChanged,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.descriptionColor,
    this.descriptionFontSize,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedValue == id;

    return GestureDetector(
      onTap: () => onSelectionChanged(id),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SimpleCustomCheckbox(
            isSelected: isSelected,
            onTap: () => onSelectionChanged(id),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: padding ?? const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.brandNeutral100,
                borderRadius:
                    borderRadius ?? const BorderRadius.all(Radius.circular(8)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B3Bold(text: title),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: descriptionFontSize ?? 10,
                      fontWeight: FontWeight.w400,
                      color: descriptionColor ?? AppColors.brandNeutral500,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Generic option model that can be used for any type of options
class OptionModel {
  final String id;
  final String title;
  final String description;
  final Map<String, dynamic>? metadata; // Additional data if needed

  OptionModel({
    required this.id,
    required this.title,
    required this.description,
    this.metadata,
  });
}