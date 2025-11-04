import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/company_selection_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CompanyField extends ConsumerWidget {
  final CompanyEntity company;

  const CompanyField({
    super.key,
    required this.company,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.watch(docInitiationPageProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: AppLocalizations.of(context)?.company ?? 'Company'),
        const SizedBox(height: 8),
        TextFormField(
          controller: TextEditingController(text: company.name),
          readOnly: true,
          onTap: () {
            openCustomBottomSheet(
              context: context,
              child: CompanySelectionWidget(
                onCompanySelected: (company) {
                  viewmodel.selectCompany(company);
                },
              ),
            );
          },
          style: TextStyles.b3Medium(),
          decoration: InputDecoration(
            isCollapsed: true,
            contentPadding: const EdgeInsetsDirectional.symmetric(
              vertical: 12.0,
              horizontal: 16.0,
            ),
            hintText: AppLocalizations.of(context)?.company_name_ex ?? 'e.g. Airavat Pvt Ltd',
            hintStyle: TextStyles.b3Medium(
              color: AppColors.brandNeutral400,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandPrimary600,
                width: 1.0,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.stateRed400,
                width: 1.0,
              ),
            ),
            suffixIcon: Padding(
              padding: const EdgeInsetsDirectional.only(end: 16.0),
              child: SizedBox(
                width: 18.0,
                height: 18.0,
                child: SvgPicture.asset(
                  AppIcons.downArrowIcon,
                  height: 18.0,
                  width: 18.0,
                ),
              ),
            ),
            suffixIconConstraints: const BoxConstraints(
              maxHeight: 18.0,
              maxWidth: 34.0,
            ),
          ),
        ),
      ],
    );
  }
}
