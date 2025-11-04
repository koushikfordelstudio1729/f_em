import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CompanySelectionWidget extends StatelessWidget {
  final Function(CompanyEntity) onCompanySelected;

  const CompanySelectionWidget({super.key, required this.onCompanySelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  color: Colors.transparent,
                  padding: const EdgeInsets.only(right: 16, bottom: 10),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      AppColors.brandNeutral900,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              H3Medium(
                text: AppLocalizations.of(context)?.company ?? 'Company',
              ),
            ],
          ),
          const SizedBox(height: 28),
          AlphaNumericTextfieldWidget(
            hintText: AppLocalizations.of(context)?.company_name_ex ??
                'e.g. Airavat Pvt Ltd',
            leadingIconPath: AppIcons.searchIcon,
            onTextChanged: (value) {},
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: _buildCompanyList(
                context,
                [
                  const CompanyEntity(name: 'Airavat Pvt Ltd'),
                  const CompanyEntity(name: 'Andheri Logistics Pvt Ltd'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildCompanyList(BuildContext context, List<CompanyEntity> companies) {
    return Column(
      children: List.generate(companies.length * 2 - 1, (index) {
        if (index.isEven) {
          // Company list item
          final companyIndex = index ~/ 2;
          return GestureDetector(
            onTap: () {
              // Call the callback function with the selected company
              onCompanySelected(companies[companyIndex]);
              Navigator.pop(context); // Close the bottom sheet
            },
            child: _buildCompanyListItem(context, companies[companyIndex]),
          );
        } else {
          // Divider with padding (8px before and after)
          return const Padding(
            padding: EdgeInsets.only(
              top: 8.0,
              bottom: 8.0,
              left: 48.0,
            ),
            child: Divider(
              height: 1,
              color: AppColors.brandNeutral200,
            ),
          );
        }
      }),
    );
  }

  _buildCompanyListItem(BuildContext context, CompanyEntity company) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.accentIndigo200,
            child: B2Bold(
              text: _getInitials(company.name),
              color: AppColors.accentIndigo800,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: B3Bold(text: company.name),
          ),
        ],
      ),
    );
  }

  String _getInitials(String? name) {
    if (name == null || name.isEmpty) return '';
    final words = name.split(' ');
    if (words.length == 1) {
      return words.first.substring(0, 2).toUpperCase();
    }
    return '${words[0][0]}${words[1][0]}'.toUpperCase();
  }
}
