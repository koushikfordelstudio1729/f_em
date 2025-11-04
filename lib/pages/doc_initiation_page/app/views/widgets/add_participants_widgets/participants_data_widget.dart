import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/add_participants_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/radio_group_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/reorderable_participants_and_group_list.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/workflow_type_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../../commons/constants/enums.dart';

class ParticipantsDataWidget extends ConsumerStatefulWidget {
  const ParticipantsDataWidget({super.key});

  @override
  ParticipantsDataWidgetState createState() => ParticipantsDataWidgetState();
}

class ParticipantsDataWidgetState
    extends ConsumerState<ParticipantsDataWidget> {
  @override
  Widget build(BuildContext context) {
    ref.watch(docInitiationPageProvider);
    ref.watch(globalEnvelopeProvider);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Ensure the column shrinks
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B3Medium(
                    text: AppLocalizations.of(context)?.participants ??
                        'Participants'),
                GestureDetector(
                  onTap: () => openCustomBottomSheet(
                    context: context,
                    child: const AddParticipantsWidget(),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppIcons.addIcon,
                        width: 16,
                        height: 16,
                        colorFilter: const ColorFilter.mode(
                          AppColors.brandPrimary600,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 4),
                      B3Medium(
                        text: AppLocalizations.of(context)?.add_participant ??
                            'Add participant',
                        color: AppColors.brandPrimary600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Expanded(
              child: ReorderableParticipantAndGroupList(),
            ),
          ],
        ),
      ),
    );
  }
}
