import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:flutter/material.dart';

class ParticipantsContainerWidget extends StatelessWidget {
  final ParticipantEntity participant;

  const ParticipantsContainerWidget({super.key, required this.participant});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      color: Colors.transparent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Circle avatar with short name
          CircleAvatar(
            backgroundColor: AppColors.accentIndigo100,
            child: B2Bold(
                text: Utils.getInitials(participant.name ?? ''),
                color: AppColors.accentIndigo800),
          ),
          const SizedBox(width: 8),
          // Name and email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B3Bold(
                    text: participant.name ?? '',
                    color: AppColors.brandNeutral900),
                B4Medium(
                    text: participant.email ?? '',
                    color: AppColors.brandNeutral700),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Role chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0.5),
            decoration: BoxDecoration(
              color: AppColors.brandNeutral200,
              borderRadius: BorderRadius.circular(32),
            ),
            child: B4Medium(
              text: participant.role.toString().split('.').last,
              color: AppColors.brandNeutral600,
            ),
          ),
        ],
      ),
    );
  }
}
