import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/dropdown_checkbox%20_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';

class CheckboxDropdown<T> extends StatelessWidget {
  final String label;
  final List<T> selectedValues; // Change from T? to List<T>
  final List<T> items;
  final ValueChanged<List<T>> onItemSelected;
  final String Function(T) getDisplayText;
  final bool isInfo;
  final VoidCallback? onInfoClicked;
  final void Function(BuildContext context)? onClick;

  const CheckboxDropdown({
    super.key,
    required this.label,
    required this.selectedValues, // Change here
    required this.items,
    required this.onItemSelected,
    required this.getDisplayText,
    this.isInfo = false,
    this.onInfoClicked,
    this.onClick,
  });

  void _handleTap(BuildContext context) {
    if (onClick != null) {
      onClick!(context);
    } else {
      openCustomBottomSheet(
        context: context,
        child: DropdownCheckboxContent<T>(
          title: label,
          items: items,
          selectedValues: selectedValues, // Pass list here
          onItemSelected: onItemSelected,
          getDisplayText: getDisplayText,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyles.b3Medium(),
            ),
            if (isInfo && onInfoClicked != null) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onInfoClicked,
                child: SvgPicture.asset(
                  AppIcons.infoIcon,
                  width: 18,
                  height: 18,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandNeutral600,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _handleTap(context),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: AppColors.brandNeutral200, width: 1.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: 
                Text(
                  selectedValues.isNotEmpty
                      ? selectedValues
                          .map(getDisplayText)
                          .join(', ') // Display comma-separated values
                      : 'Select $label',
                  style: TextStyles.b3Medium(
                    color: selectedValues.isNotEmpty
                        ? AppColors.brandNeutral900
                        : AppColors.brandNeutral400,
                  ),
                ),
                ),
                SvgPicture.asset(
                  AppIcons.downArrowIcon,
                  width: 18,
                  height: 18,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
