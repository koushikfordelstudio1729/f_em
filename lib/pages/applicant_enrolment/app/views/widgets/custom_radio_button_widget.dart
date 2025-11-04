import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomRadioButtonWidget extends StatelessWidget {
  final String title;
  final String value;
  final String? selectedValue;
  final Function(String) onChanged;

  const CustomRadioButtonWidget({
    super.key,
    required this.title,
    required this.value,
    required this.selectedValue,
    required this.onChanged,
  });

  bool get isSelected => selectedValue == value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.brandPrimary600
                      : AppColors.brandNeutral300,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.brandPrimary600,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            B3Regular(
              text: title,
              color: AppColors.brandNeutral900,
            ),
          ],
        ),
      ),
    );
  }
}
