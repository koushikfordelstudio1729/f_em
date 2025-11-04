import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart'; // Import AppIcons
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participants_group_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ParticipantOrGroupCardWidget extends ConsumerWidget {
  final ParticipantEntity? participant;
  final ParticipantsGroupEntity? group;
  final int index;

  const ParticipantOrGroupCardWidget({
    super.key,
    this.participant,
    this.group,
    required this.index,
  }) : assert(participant != null || group != null,
            'Either participant or group must be provided.');

  String getRoleText(ParticipantRole? role) {
    switch (role) {
      case ParticipantRole.signer:
        return 'Signer';
      case ParticipantRole.reviewer:
        return 'Reviewer';
      case ParticipantRole.ccRecipient:
        return 'CC Recipient';
      default:
        return 'Unknown Role';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(docInitiationPageProvider.notifier);
    ref.watch(docInitiationPageProvider);
    final envelopeState = ref.watch(globalEnvelopeProvider);
    final envelopeViewModel = ref.read(globalEnvelopeProvider.notifier);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: AppColors.brandNeutral100,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                // Handle removal based on whether it's a participant or group
                if (participant != null) {
                  viewModel.removeParticipantFromEnvelope(participant!, ref);
                } else if (group != null) {
                  viewModel.removeGroupFromEnvelope(group!);
                }
              },
              child: SvgPicture.asset(
                AppIcons.minusCircleIcon,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  AppColors.stateRed700,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 24,
              backgroundColor: participant?.backgroundColor,
              child: participant != null
                  ? B2Bold(
                      text: Utils.getInitials(participant!.name ??
                          AppLocalizations.of(context)?.unknown ??
                          'Unknown'),
                      color: AppColors.brandNeutral900,
                    )
                  : SvgPicture.asset(
                      AppIcons.groupIcon,
                      width: 24,
                      height: 24,
                      colorFilter: const ColorFilter.mode(
                        AppColors.accentPurple800,
                        BlendMode.srcIn,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (participant != null) ...[
                    Row(
                      children: [
                        B3Bold(
                            text: participant!.name ??
                                AppLocalizations.of(context)?.unknown ??
                                'Unknown'),
                        if (participant!.isExternal) const SizedBox(width: 4),
                        if (participant!.isExternal)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 1, horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32),
                              color: AppColors.brandSecondary200,
                            ),
                            child: B4Regular(
                                text:
                                    AppLocalizations.of(context)?.ext ?? "Ext",
                                color: AppColors.brandSecondary800),
                          )
                      ],
                    ),
                    const SizedBox(height: 2),
                    B4Regular(
                      text: participant!.email ?? '',
                      color: AppColors.brandNeutral700,
                    ),
                    const SizedBox(height: 8),
                    B4Bold(
                      text: getRoleText(participant!.role),
                      color: AppColors.brandNeutral600,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.brandNeutral300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 8),
                      child: B4Medium(
                        text: participant!.signingFlowType ==
                                WorkflowType.parallel
                            ? 'Parallel'
                            : 'Serial',
                      ),
                    )
                  ] else if (group != null) ...[
                    B3Bold(
                        text: group!.groupName ??
                            AppLocalizations.of(context)?.unnamed_group ??
                            'Unnamed Group'),
                    const SizedBox(height: 2),
                    B4Regular(
                      text:
                          '${group!.participants.length} "${AppLocalizations.of(context)?.participants ?? "participants"}"',
                      color: AppColors.brandNeutral700,
                    ),
                    B4Bold(
                      text: getRoleText(group!.role),
                      color: AppColors.brandNeutral600,
                    ),
                  ],
                ],
              ),
            ),
            ReorderableDelayedDragStartListener(
              index: index,
              child: SizedBox(
                width: 24,
                height: 24,
                child: SvgPicture.asset(
                  AppIcons.draggerIcon,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandNeutral900,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
