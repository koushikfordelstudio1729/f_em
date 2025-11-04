import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MoreOptionDropdown<T> extends StatelessWidget {
  final String label;
  final T? selectedValue;
  final List<T> items;
  final ValueChanged<T> onItemSelected;
  final String Function(T) getDisplayText;
  final bool isInfo;
  final VoidCallback? onInfoClicked;
  // Changed return type to void
  final void Function(BuildContext context)? onClick;

  const MoreOptionDropdown({
    super.key,
    required this.label,
    required this.selectedValue,
    required this.items,
    required this.onItemSelected,
    required this.getDisplayText,
    this.isInfo = false,
    this.onInfoClicked,
    this.onClick,
  });

  void _handleTap(BuildContext context) {
    if (onClick != null) {
      // Use custom click handler if provided
      onClick!(context);
    } else {
      // Default bottom sheet behavior
      openCustomBottomSheet(
          context: context,
          child: MoreOptionDropdownBottomSheet<T>(
              items: items,
              selectedValue: selectedValue,
              onItemSelected: onItemSelected,
              getDisplayText: getDisplayText,
              label: label));
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayText =
        selectedValue != null ? getDisplayText(selectedValue!) : '';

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
                Text(
                  displayText.isEmpty ? '(${AppLocalizations.of(context)?.select ?? "Select"}) $label' : displayText,
                  style: TextStyles.b3Medium(
                    color: displayText.isEmpty
                        ? AppColors.brandNeutral400
                        : AppColors.brandNeutral900,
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
