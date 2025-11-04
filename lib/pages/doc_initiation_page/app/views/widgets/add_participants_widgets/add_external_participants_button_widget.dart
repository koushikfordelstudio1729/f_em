import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/add_external_participant_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddExternalParticipantsButtonWidget extends StatelessWidget {
  final bool addToGroup;
  final bool isTemplate;
  final int filteredParticipants;

  const AddExternalParticipantsButtonWidget({
    super.key,
    required this.addToGroup,
    this.isTemplate = false,
    this.filteredParticipants = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        openCustomBottomSheet(
          context: context,
          child: ExternalParticipantsWidget(
            addToGroup: addToGroup,
          ),
        );
      },
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                AppIcons.addIcon, // Using the add icon here
                width: 16,
                height: 16,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 8),
              B3Bold(
                text: AppLocalizations.of(context)?.add_external_participant ??
                    'Add external participant',
                color: AppColors.brandPrimary600,
              ),
            ],
          ),
          if (isTemplate) ...[
            if (filteredParticipants > 0) ...[
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.brandNeutral300,
                    width: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ]
          ]
        ],
      ),
    );
  }
}
