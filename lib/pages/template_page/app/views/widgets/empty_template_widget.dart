import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmptyTemplateWidget extends StatelessWidget {
  const EmptyTemplateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Container(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.emptyTemplate,
                    height: 125,
                  ),
                  const SizedBox(height: 16),
                  H2Medium(
                    text: AppLocalizations.of(context)?.no_templates_found ??  'No templates found',
                    color: AppColors.brandNeutral900,
                  ),
                  const SizedBox(height: 4),
                  B3Medium(
                    text: AppLocalizations.of(context)?.please_contact_admin_to_create_a_template ??  'Please contact admin to create a template',
                    color: AppColors.brandNeutral600,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
