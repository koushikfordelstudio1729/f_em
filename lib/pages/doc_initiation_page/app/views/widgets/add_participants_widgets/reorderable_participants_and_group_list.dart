import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participant_or_group_card_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_or_group.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReorderableParticipantAndGroupList extends ConsumerWidget {
  const ReorderableParticipantAndGroupList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(docInitiationPageProvider.notifier);
    ref.watch(docInitiationPageProvider);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final isDraft = globalEnvelopeState.isDraft;

    final combinedList = viewModel.combineParticipantsAndGroups();

    // Count dummy participants that need real assignments
    final dummyParticipants = isDraft
        ? combinedList
            .where((item) =>
                item.type == ParticipantOrGroupType.participant &&
                (item.participant?.name?.startsWith('Signatory') ?? false))
            .toList()
        : <ParticipantOrGroup>[];

    // Filter out dummy participants from display
    final displayList = isDraft
        ? combinedList
            .where((item) =>
                item.type != ParticipantOrGroupType.participant ||
                !(item.participant?.name?.startsWith('Signatory') ?? false))
            .toList()
        : combinedList;

    return Column(
      children: [
        Expanded(
            child: displayList.isEmpty
                ? Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.maxFinite,
                          padding: const EdgeInsets.fromLTRB(0, 12, 0, 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.brandNeutral100,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppImages.noParticipants,
                                height: 92,
                              ),
                              const SizedBox(height: 12),
                              B3Medium(
                                text:
                                    'Please add atleast ${dummyParticipants.length} more participant${dummyParticipants.length > 1 ? 's' : ''} before proceeding',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  )
                : ReorderableListView.builder(
                    itemCount: displayList.length,
                    onReorder: (oldIndex, newIndex) {
                      viewModel.reorderParticipantsOrGroups(oldIndex, newIndex);
                    },
                    itemBuilder: (context, index) {
                      final item = displayList[index];

                      if (item.type == ParticipantOrGroupType.participant) {
                        return ParticipantOrGroupCardWidget(
                          key: ValueKey(
                              'participant-${item.participant!.email}-$index'),
                          participant: item.participant!,
                          index: index,
                        );
                      } else if (item.type == ParticipantOrGroupType.group) {
                        return ParticipantOrGroupCardWidget(
                          key:
                              ValueKey('group-${item.group!.groupName}-$index'),
                          group: item.group!,
                          index: index,
                        );
                      }

                      return const SizedBox
                          .shrink(); // fallback in case of invalid data
                    },
                  )),
      ],
    );
  }
}
