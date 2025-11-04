import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AssigneeSelectionWidget extends StatelessWidget {
  final List<ParticipantEntity> participants;
  final int currentParticipant;
  final Function(int) onParticipantSelected;

  const AssigneeSelectionWidget({
    super.key,
    required this.participants,
    required this.currentParticipant,
    required this.onParticipantSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Filter only signer participants
    final signers =
        participants.where((p) => p.role == ParticipantRole.signer).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 12, bottom: 12),
          child: H2Medium(
            text: AppLocalizations.of(context)?.assigned_to ?? 'Assigned to',
          ),
        ),
        Column(
          children: List.generate(signers.length * 2 - 1, (index) {
            if (index.isEven) {
              final participantIndex =
                  participants.indexOf(signers[index ~/ 2]);
              return _buildAssigneeListItem(
                participantIndex,
                context,
                signers[index ~/ 2],
              );
            } else {
              return const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Divider(height: 1, color: AppColors.brandNeutral200),
              );
            }
          }),
        ),
      ],
    );
  }

  Widget _buildAssigneeListItem(
    int participantIndex,
    BuildContext context,
    ParticipantEntity participant,
  ) {
    final isSelected = participantIndex == currentParticipant;

    return InkWell(
      onTap: () {
        onParticipantSelected(participantIndex);
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.accentIndigo200,
              child: B2Bold(
                text: Utils.getInitials(participant.name ??
                    AppLocalizations.of(context)?.unknown ??
                    'Unknown'),
                color: AppColors.accentIndigo800,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B3Bold(text: participant.name ?? ''),
                  const SizedBox(height: 2),
                  B4Medium(
                    text: participant.email ?? '',
                    color: AppColors.brandNeutral700,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.brandNeutral200,
                borderRadius: BorderRadius.circular(32),
              ),
              child: B4Medium(
                text: AppLocalizations.of(context)?.signer ?? 'Signer',
                color: AppColors.brandNeutral600,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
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
          ],
        ),
      ),
    );
  }
}
