import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/search_participants_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddParticipantButton extends ConsumerStatefulWidget {
  final int? index;

  const AddParticipantButton({
    super.key,
    this.index,
  });

  @override
  ConsumerState<AddParticipantButton> createState() =>
      _AddParticipantButtonState();
}

class _AddParticipantButtonState extends ConsumerState<AddParticipantButton> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () async {
            setState(() {
              _isLoading = true;
            });

            await ref.read(templatePageProvider.notifier).fetchAllSigners(ref);
            setState(() {
              _isLoading = false;
            });
            if (mounted) {
              openCustomBottomSheet(
                context: context,
                child: SearchParticipantsWidget(
                  showAddExternalParticipantsButton: true,
                  isTempaltePage: true,
                  slotIndex: widget.index,
                ),
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: ShapeDecoration(
              shape: AppBorders.dashedBorder(
                dashWidth: 6.0,
                dashSpace: 6.0,
                strokeWidth: 1.0,
                color: AppColors.brandNeutral400,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: _isLoading
                ? const CustomLoader(width: 30, height: 30)
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                      const SizedBox(width: 8),
                      H4Medium(
                        text: AppLocalizations.of(context)?.add_participant ??
                            'Add participant',
                        color: AppColors.brandPrimary600,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
