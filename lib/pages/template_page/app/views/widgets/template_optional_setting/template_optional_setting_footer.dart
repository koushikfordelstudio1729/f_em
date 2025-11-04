import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplateOptionalSettingFooter extends ConsumerWidget {
  final TemplateEntity template;
  final bool isFlexiForm;

  const TemplateOptionalSettingFooter({
    super.key,
    required this.template,
    required this.isFlexiForm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);
    // final isFormValid = templateViewModel.validateForm(state);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(27, 75, 185, 0.2),
            blurRadius: 13,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: SolidButtonWidget(
                  // isEnabled: isFormValid,
                  label: AppLocalizations.of(context)?.initiate_the_envelope ??  'Initiate the envelope',
                  onPressed: () {
                    if (isFlexiForm) {
                      templateViewModel.handleInitiateFlexiFormTemplateClick(
                          template.id, ref, context);
                    } else {
                      templateViewModel.handleInitiateFormTemplateClick(
                          template.id, ref, context);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
