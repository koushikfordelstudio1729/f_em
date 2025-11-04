import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmailIdPreferenceButtomsheet extends ConsumerWidget {
  final int participantIndex;

  const EmailIdPreferenceButtomsheet({
    super.key,
    required this.participantIndex,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);

    final currentPreference =
        templateState.emailIdSelectedPreference.length > participantIndex
            ? templateState.emailIdSelectedPreference[participantIndex]
            : AppLocalizations.of(context)?.primary ?? "Primary";

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H2Medium(
            text: AppLocalizations.of(context)?.email_id_preference ?? 'Email Id preference',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  templateViewModel.updateEmailPreference(
                      participantIndex, "Primary");
                  Navigator.pop(context);
                },
                child: _buildPreferenceItem(
                  title: AppLocalizations.of(context)?.primary ?? "Primary",
                  description: "Send the notification to primary email address",
                  isSelected: currentPreference == "Primary",
                ),
              ),
              const SizedBox(height: 24),
              InkWell(
                onTap: () {
                  templateViewModel.updateEmailPreference(
                      participantIndex, "Secondary");
                  Navigator.pop(context);
                },
                child: _buildPreferenceItem(
                  title: AppLocalizations.of(context)?.secondary ?? "Secondary",
                  description:
                      AppLocalizations.of(context)?.send_the_notification_to_alternate_email_address ?? "Send the notification to alternate email address",
                  isSelected: currentPreference == "Secondary",
                ),
              ),
              const SizedBox(height: 24),
              InkWell(
                onTap: () {
                  templateViewModel.updateEmailPreference(
                      participantIndex, "Both");
                  Navigator.pop(context);
                },
                child: _buildPreferenceItem(
                  title: AppLocalizations.of(context)?.both ?? "Both",
                  description: "Send the notification to both email address",
                  isSelected: currentPreference == "Both",
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // Helper method to create preference items
  Widget _buildPreferenceItem({
    required String title,
    required String description,
    required bool isSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Text Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H4Medium(
                  text: title,
                  color: AppColors.brandNeutral900,
                ),
                const SizedBox(height: 4),
                B4Regular(
                  text: description,
                  color: AppColors.brandNeutral500,
                ),
              ],
            ),
          ),

          // Checkmark Icon if selected
          if (isSelected)
            SvgPicture.asset(
              AppIcons.checkIcon,
              key: const ValueKey('checkIcon'),
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary600,
                BlendMode.srcIn,
              ),
            )
        ],
      ),
    );
  }
}
