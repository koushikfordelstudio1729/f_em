import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ParticipantsListWidget extends ConsumerWidget {
  final List<ParticipantEntity> participants;
  final List<ParticipantEntity> selectedParticipants;
  final bool? isTempaltePage;
  final String? searchQuery;
  final bool isGroup;
  final int? slotIndex;

  const ParticipantsListWidget({
    super.key,
    required this.participants,
    required this.selectedParticipants,
    this.searchQuery,
    required this.isGroup,
    this.isTempaltePage = false,
    this.slotIndex,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docInitstate = ref.watch(docInitiationPageProvider);

    final templatePageState = ref.watch(templatePageProvider);

    return Column(
      children: participants.isEmpty
          ? []
          : List.generate(participants.length * 2 - 1, (index) {
              if (index.isEven) {
                final participantIndex = index ~/ 2;
                return _buildParticipantListItem(
                  context,
                  participants[participantIndex],
                  selectedParticipants,
                  ref,
                );
              } else {
                return const Padding(
                  padding: EdgeInsets.only(top: 8.0, bottom: 8.0, left: 48.0),
                  child: Divider(height: 1, color: AppColors.brandNeutral200),
                );
              }
            }),
    );
  }

  Widget _buildParticipantListItem(
      BuildContext context,
      ParticipantEntity participant,
      List<ParticipantEntity> selectedParticipants,
      WidgetRef ref) {
    String initials = Utils.getInitials(participant.name ?? '');

    final query = searchQuery?.toLowerCase() ?? '';
    final name =
        participant.name ?? AppLocalizations.of(context)?.unknown ?? 'Unknown';
    final nameLower = name.toLowerCase();
    int startIndex = nameLower.indexOf(query);

    bool isSelected = selectedParticipants.any((selected) =>
        selected.email?.toLowerCase() == participant.email?.toLowerCase());

    String beforeQuery = '';
    String queryPart = '';
    String afterQuery = '';

    if (query.isNotEmpty && startIndex != -1) {
      beforeQuery = name.substring(0, startIndex);
      queryPart = name.substring(startIndex, startIndex + query.length);
      afterQuery = name.substring(startIndex + query.length);
    } else if (query.isEmpty) {
      queryPart = name;
    } else {
      beforeQuery = name;
    }

    return GestureDetector(
      onTap: () {
        if (isTempaltePage == true) {
          ref
              .read(templatePageProvider.notifier)
              .addParticipant(participant, slotIndex!);
          Navigator.pop(context);
        } else if (isGroup) {
          // Keep original group selection behavior - multiple selection
          ref
              .read(docInitiationPageProvider.notifier)
              .toggleGroupParticipantSelection(participant);
        } else {
          // Keep original individual selection behavior - multiple selection
          ref
              .read(docInitiationPageProvider.notifier)
              .toggleParticipantSelection(participant);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        color: Colors.transparent,
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.accentIndigo200,
              child: B2Bold(
                text: initials,
                color: AppColors.accentIndigo800,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: beforeQuery,
                              style: TextStyles.b3Regular(),
                            ),
                            TextSpan(
                              text: queryPart,
                              style: TextStyles.b3Bold(),
                            ),
                            TextSpan(
                              text: afterQuery,
                              style: TextStyles.b3Regular(),
                            ),
                          ],
                        ),
                      ),
                      if (participant.isExternal) const SizedBox(width: 4),
                      if (participant.isExternal)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 1, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            color: AppColors.brandSecondary200,
                          ),
                          child: B4Regular(
                              text: AppLocalizations.of(context)?.ext ?? "Ext",
                              color: AppColors.brandSecondary800),
                        )
                    ],
                  ),
                  const SizedBox(height: 2),
                  B4Medium(
                    text: participant.email ?? '',
                    color: AppColors.brandNeutral700,
                  ),
                ],
              ),
            ),
            if (isTempaltePage == false)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                },
                child: isSelected
                    ? SvgPicture.asset(
                        AppIcons.checkboxCheckedIcon,
                        key: const ValueKey('checkedIcon'),
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(
                          AppColors.brandPrimary600,
                          BlendMode.srcIn,
                        ),
                      )
                    : SvgPicture.asset(
                        AppIcons.checkboxUncheckedIcon,
                        key: const ValueKey('uncheckedIcon'),
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(
                          AppColors.brandNeutral600,
                          BlendMode.srcIn,
                        ),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
