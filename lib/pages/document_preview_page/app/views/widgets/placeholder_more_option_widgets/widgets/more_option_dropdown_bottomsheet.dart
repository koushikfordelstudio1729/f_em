import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';

class MoreOptionDropdownBottomSheet<T> extends StatelessWidget {
  final List<T> items;
  final T? selectedValue;
  final ValueChanged<T> onItemSelected;
  final String Function(T) getDisplayText;
  final String label;

  const MoreOptionDropdownBottomSheet({
    Key? key,
    required this.items,
    required this.selectedValue,
    required this.onItemSelected,
    required this.getDisplayText,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H2Medium(
                text: label,
                color: AppColors.brandNeutral900,
              ),
              const SizedBox(height: 12.0),
              ...items.map((item) {
                final isSelected = item == selectedValue;
                return GestureDetector(
                  onTap: () {
                    onItemSelected(item);
                    Navigator.pop(context);
                  },
                  behavior:
                      HitTestBehavior.opaque, // Makes entire area tappable
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          // Allows row to take full width
                          child: H4Medium(
                            text: getDisplayText(item),
                            color: isSelected
                                ? AppColors.brandPrimary600
                                : AppColors.brandNeutral900,
                          ),
                        ),
                        if (isSelected)
                          SvgPicture.asset(
                            AppIcons.checkIcon,
                            width: 18,
                            height: 18,
                            colorFilter: const ColorFilter.mode(
                              AppColors.brandPrimary600,
                              BlendMode.srcIn,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
