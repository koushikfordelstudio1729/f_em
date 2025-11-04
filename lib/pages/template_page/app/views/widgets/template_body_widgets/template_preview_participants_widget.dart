import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/edit_participants_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/participants_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplatePreviewParticipantsWidget extends ConsumerWidget {
  const TemplatePreviewParticipantsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              H2Medium(
                text: AppLocalizations.of(context)?.participants ??
                    'Participants',
                color: AppColors.brandNeutral900,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  templateViewModel.saveParticipantChanges();
                  openCustomBottomSheet(
                    context: context,
                    child: const EditParticipants(),
                  );
                },
                child: SvgPicture.asset(
                  AppIcons.editIcon,
                  key: const ValueKey('editIcon'),
                  width: 20,
                  height: 20,
                  color: AppColors.brandPrimary600,
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:
                templateState.selectedParticipants.asMap().entries.map((entry) {
              final participant = entry.value;
              final isFirst = entry.key == 0;
              final isLast =
                  entry.key == templateState.selectedParticipants.length - 1;

              // Only show if participant has either name or email
              if ((participant.name?.isNotEmpty ?? false) ||
                  (participant.email?.isNotEmpty ?? false)) {
                return Column(
                  children: [
                    ParticipantsContainerWidget(participant: participant),
                    if (!isLast) const SizedBox(height: 4),
                    if (!isLast)
                      const Padding(
                        padding: EdgeInsetsDirectional.only(start: 48),
                        child: Divider(
                          thickness: 1,
                          color: AppColors.brandNeutral200,
                        ),
                      ),
                    if (!isLast) const SizedBox(height: 4),
                  ],
                );
              } else {
                return const SizedBox.shrink();
              }
            }).toList(),
          )
        ],
      ),
    );
  }
}
