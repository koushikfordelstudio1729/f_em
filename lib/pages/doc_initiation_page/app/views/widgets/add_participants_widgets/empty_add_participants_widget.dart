import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/add_participants_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EmptyAddParticipantsWidget extends ConsumerWidget {
  const EmptyAddParticipantsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(16), // Add padding to the whole container
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text:
                  AppLocalizations.of(context)?.participants ?? 'Participants',
            ),
            const SizedBox(height: 8),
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
                    text: AppLocalizations.of(context)?.no_participants_added ??
                        'No participants added',
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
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
                    onTap: () => openCustomBottomSheet(
                      context: context,
                      child: const AddParticipantsWidget(),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 8),
            // const CreateGroupButton(),
          ],
        ),
      ),
    );
  }
}
