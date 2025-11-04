import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/email_id_preference_buttomsheet/email_id_preference_buttomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectedParticipantCard extends ConsumerWidget {
  final String name;
  final String email;
  final String initials;
  final VoidCallback onRemove;
  final int participantIndex;
  final bool isEditable;

  const SelectedParticipantCard({
    super.key,
    required this.name,
    required this.email,
    required this.initials,
    required this.onRemove,
    required this.participantIndex,
    this.isEditable = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final emailIdPreference =
        templateState.emailIdSelectedPreference.length > participantIndex
            ? templateState.emailIdSelectedPreference[participantIndex]
            : "Primary";

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: isEditable ? onRemove : null,
            child: SvgPicture.asset(
              AppIcons.minusCircleIcon,
              height: 24,
            ),
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            backgroundColor: AppColors.accentIndigo200,
            radius: 24,
            child: B2Bold(text: initials, color: AppColors.accentIndigo800),
          ),
          const SizedBox(width: 12),

          // Middle Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B3Bold(text: name, color: AppColors.brandNeutral900),
                const SizedBox(height: 2),
                B4Regular(text: email, color: AppColors.brandNeutral700),
                const SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    openCustomBottomSheet(
                        context: context,
                        child: EmailIdPreferenceButtomsheet(
                          participantIndex: participantIndex,
                        ));
                  },
                  child: Row(
                    children: [
                      B4Bold(
                          text: emailIdPreference,
                          color: AppColors.brandPrimary600),
                      const SizedBox(width: 4),
                      SvgPicture.asset(
                        AppIcons.downArrowIcon,
                        height: 18,
                        colorFilter: const ColorFilter.mode(
                            AppColors.brandPrimary600, BlendMode.srcIn),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
