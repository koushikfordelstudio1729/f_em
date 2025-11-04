import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/select_current_participant_widget.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ParticipantSelectionButton extends StatelessWidget {
  final List<ParticipantEntity> participants;
  final int currentParticipant;
  final ValueChanged<int> onParticipantSelected;
  final GlobalKey? buttonKey;
  final bool hasWhiteBorder;

  const ParticipantSelectionButton({
    super.key,
    required this.participants,
    required this.onParticipantSelected,
    required this.currentParticipant,
    this.buttonKey,
    this.hasWhiteBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: buttonKey ?? buttonKey,
      padding: const EdgeInsets.all(6),
      height: 40,
      constraints: const BoxConstraints(minWidth: 144),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: hasWhiteBorder ? AppColors.brandNeutral100 : Colors.transparent,
      ),
      child: Center(
        child: GestureDetector(
          onTap: () => {
            openCustomBottomSheet(
              context: context,
              child: ParticipantSelectionWidget(
                participants: participants,
                currentParticipant: currentParticipant,
                onParticipantSelected: onParticipantSelected,
              ),
            )
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              H4Medium(
                text: participants[currentParticipant].name ?? AppLocalizations.of(context)?.unknown ?? "Unknown",
              ),
              const SizedBox(width: 8),
              SvgPicture.asset(
                AppIcons.upArrowIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
