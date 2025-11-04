import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplatePreviewFooter extends ConsumerWidget {
  final String buttonText;
  final TemplateEntity template;
  final bool isFlexiForm;

  const TemplatePreviewFooter({
    super.key,
    required this.buttonText,
    required this.template,
    this.isFlexiForm = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(templatePageProvider);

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
                  label: buttonText,
                  isEnabled: true,
                  onPressed: () async {
                    if (buttonText == 'Assign participants') {
                      await ref
                          .read(templatePageProvider.notifier)
                          .handleAssignParticipantsClick(context, template);
                    }

                    if (buttonText == 'Proceed') {
                      ref
                          .read(templatePageProvider.notifier)
                          .handlePreviewProceedClick(
                            context,
                            ref,
                            template,
                            isFlexiForm,
                          );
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
