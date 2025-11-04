import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RadioGroupWidget<T> extends StatelessWidget {
  final T selectedValue;
  final List<T> values;
  final ValueChanged<T?> onChanged;
  final String Function(T) labelBuilder;
  final bool enabled;

  const RadioGroupWidget({
    super.key,
    required this.selectedValue,
    required this.values,
    required this.onChanged,
    required this.labelBuilder,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: values.asMap().entries.map(
                (entry) {
                  final index = entry.key;
                  final value = entry.value;
                  return Row(
                    children: [
                      GestureDetector(
                        onTap: enabled
                            ? () {
                                onChanged(value); // Trigger only if enabled
                              }
                            : null,
                        child: Row(
                          children: [
                            Transform.scale(
                              scale: 1,
                              child: Radio<T>(
                                value: value,
                                groupValue: selectedValue,
                                activeColor: enabled
                                    ? AppColors.brandPrimary600
                                    : AppColors
                                        .brandNeutral400, // Use a lighter color when disabled
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                onChanged: enabled
                                    ? onChanged
                                    : null, // Pass null to onChanged when disabled
                              ),
                            ),
                            const SizedBox(width: 4),
                            B3Bold(
                              text: labelBuilder(value),
                              color: enabled
                                  ? AppColors.brandNeutral900
                                  : AppColors
                                      .brandNeutral400, // Gray out text when disabled
                            ),
                          ],
                        ),
                      ),
                      // Add SizedBox only if it's not the last item
                      if (index != values.length - 1) const SizedBox(width: 28),
                    ],
                  );
                },
              ).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
