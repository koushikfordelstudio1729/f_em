import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ParticipantSelectionWidget extends StatelessWidget {
  final List<ParticipantEntity> participants;
  final int currentParticipant;
  final Function(int) onParticipantSelected;

  const ParticipantSelectionWidget({
    super.key,
    required this.participants,
    required this.currentParticipant,
    required this.onParticipantSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: List.generate(participants.length * 2 - 1, (index) {
          if (index.isEven) {
            final participantIndex = index ~/ 2;
            return _buildParticipantListItem(
                participantIndex, context, participants[participantIndex]);
          } else {
            return const Padding(
              padding: EdgeInsets.only(top: 8.0, bottom: 8.0, left: 48.0),
              child: Divider(height: 1, color: AppColors.brandNeutral200),
            );
          }
        }),
      ),
    );
  }

  GestureDetector _buildParticipantListItem(int participantIndex,
      BuildContext context, ParticipantEntity participant) {
    return GestureDetector(
      onTap: () {
        onParticipantSelected(participantIndex);
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        color: Colors.transparent,
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: participant.backgroundColor,
              child: B2Bold(
                text: Utils.getInitials(participant.name ?? AppLocalizations.of(context)?.unknown ?? "Unknown" ),
                color: AppColors.brandNeutral900,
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
            _buildParticipantRole(participant.role, context),
          ],
        ),
      ),
    );
  }

  Widget _buildParticipantRole(ParticipantRole? role, BuildContext context) {
    String roleText;
    switch (role) {
      case ParticipantRole.signer:
        roleText =  AppLocalizations.of(context)?.signer ?? 'Signer';
        break;
      case ParticipantRole.reviewer:
        roleText =  AppLocalizations.of(context)?.reviewer ?? 'Reviewer';
        break;
      case ParticipantRole.ccRecipient:
        roleText =  AppLocalizations.of(context)?.cc_recipient ?? 'CC Recipient';
        break;
      default:
        roleText =  AppLocalizations.of(context)?.unknown ?? 'Unknown';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral200,
        borderRadius: BorderRadius.circular(32),
      ),
      child: B4Medium(text: roleText, color: AppColors.brandNeutral600),
    );
  }
}
