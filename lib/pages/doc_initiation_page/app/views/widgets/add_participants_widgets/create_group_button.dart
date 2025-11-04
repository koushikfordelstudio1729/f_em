import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/create_group_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CreateGroupButton extends StatelessWidget {
  const CreateGroupButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 4,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AppIcons.groupIcon,
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary600,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            B3Medium(
              text: AppLocalizations.of(context)?.create_a_group ??
                  'Create a group',
              color: AppColors.brandPrimary600,
            ),
          ],
        ),
      ),
      onTap: () => openCustomBottomSheet(
        context: context,
        child: const CreateGroupWidget(),
      ),
    );
  }
}
