import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class TemplateCard extends ConsumerWidget {
  const TemplateCard({
    super.key,
    required this.template,
    this.linkworklfowId = 0,
  });

  final TemplateEntity template;
  final int? linkworklfowId;

  String getTemplateTypeText(int type) {
    switch (type) {
      case 1:
        return "Form Serial";
      case 2:
        return "Flexiform - Serial";
      case 3:
        return "Form Parallel";
      case 4:
        return "Flexiform - Parallel";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String typeText = getTemplateTypeText(template.type);

    return GestureDetector(
      onTap: () {
        ref
            .read(templatePageProvider.notifier)
            .handleTemplateCardClick(template, context, ref, linkworklfowId);
      },
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: AppColors.brandNeutral100,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.templateFileIcon),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          template.name,
                          style: const TextStyle(
                            fontFamily: 'DM Sans',
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: AppColors.brandNeutral900,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if (typeText.isNotEmpty)
                          Text(
                            typeText,
                            style: const TextStyle(
                              fontFamily: 'DM Sans',
                              fontSize: 12.0,
                              color: AppColors.brandNeutral600,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
