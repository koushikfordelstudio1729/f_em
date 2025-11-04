import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/template_card.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplatesListWidget extends StatelessWidget {
  final List<TemplateEntity> templates;
  final bool showHeader;
  final int? linkworklfowId;

  const TemplatesListWidget({
    super.key,
    required this.templates,
    this.showHeader = true,
    this.linkworklfowId = 0
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 12.0, left: 16.0, right: 16.0, bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showHeader)
             Text(
             AppLocalizations.of(context)?.templates ?? 'Templates',
              style: const TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 12.0,
                fontWeight: FontWeight.normal,
                color: AppColors.brandNeutral500,
              ),
            ),
          if (showHeader) const SizedBox(height: 8.0),
          Column(
            children: List.generate(templates.length, (index) {
              final template = templates[index];
              return Column(
                children: [
                  TemplateCard(template: template, linkworklfowId: linkworklfowId),
                  if (index != templates.length - 1)
                    const SizedBox(height: 8.0),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
