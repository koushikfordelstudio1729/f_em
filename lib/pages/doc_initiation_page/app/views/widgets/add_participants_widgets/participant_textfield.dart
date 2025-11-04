import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/search_participants_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ParticipantTextfield extends ConsumerWidget {
  final bool isGroup;
  final ParticipantRole role;
  const ParticipantTextfield({
    super.key,
    this.isGroup = false, 
    required this.role,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        TextFormField(
          readOnly: true,
          onTap: () async {
            await ref.read(docInitiationPageProvider.notifier).getSigners(ref);
            openCustomBottomSheet(
              context: context,
              child: SearchParticipantsWidget(
                isGroup: isGroup,
                role: role,
              ),
            );
          },
          decoration: InputDecoration(
            prefixIcon: Padding(
              padding: const EdgeInsets.all(14.0),
              child: SvgPicture.asset(
                AppIcons.searchIcon,
                width: 16,
                height: 16,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral900,
                  BlendMode.srcIn,
                ),
              ),
            ),
            hintText: AppLocalizations.of(context)?.search_by_name_or_email ??
                'Search by name or email',
            hintStyle: TextStyles.b3Medium(color: AppColors.brandNeutral400),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.brandNeutral300.withOpacity(0.5),
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.brandNeutral300.withOpacity(0.5),
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.brandPrimary600,
                width: 1.0,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 16,
            ),
          ),
          inputFormatters: [LengthLimitingTextInputFormatter(200)],
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.brandNeutral900,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            SvgPicture.asset(
              AppIcons.infoIcon,
              width: 16,
              height: 16,
              colorFilter: const ColorFilter.mode(
                AppColors.brandNeutral600,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 8),
            B4Medium(
              text: AppLocalizations.of(context)?.enter_minimum_4_characters ??
                  'Enter minimum 4 characters',
              color: AppColors.brandNeutral600,
            ),
          ],
        ),
      ],
    );
  }
}
