import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/components/switch/app/views/custom_switch.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MoreOptionToggle extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isInfo;
  final VoidCallback? onInfoClicked;
  final bool isOptional;

  const MoreOptionToggle({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isInfo = false,
    this.onInfoClicked,
    this.isOptional = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      WidgetSpan(
                        child: B3Medium(
                            text: label), // Main label styled with B3Medium
                      ),
                      if (isOptional) ...[
                        WidgetSpan(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 4), // Space before optional text
                            child: B4Medium(
                              text: AppLocalizations.of(context)?.optional ??
                                  '(optional)', // Optional text styled with B4Medium
                              color: AppColors
                                  .brandNeutral500, // Optional text color
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (isInfo && onInfoClicked != null) ...[
                  const SizedBox(
                      width: 8), // Space between optional and info icon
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
          ],
        ),
        CustomSwitch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
