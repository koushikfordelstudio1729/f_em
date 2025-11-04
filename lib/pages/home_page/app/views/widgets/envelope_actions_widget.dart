import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/envelope_actions_widget_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EnvelopeActionsWidget extends ConsumerWidget {
  const EnvelopeActionsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
          top: 16.0, start: 20.0, end: 20.0, bottom: 6.0),
      child: Column(
        children: [
         if (ref.watch(authProvider).user!.profileDetailsEntity!.parentId == 0 ||
                    ref.watch(authProvider).user!.profileDetailsEntity!.isAdmin! ||
                    ref.watch(authProvider).user!.profileDetailsEntity!.isCreateEnvelope!)
          _buildActionItem(
            imageWidget: Image.asset(
              AppImages.openEmail,
              width: 24,
              height: 24,
            ),
            title: AppLocalizations.of(context)?.create_an_envelope ?? 'Create an envelope',
            description:
                AppLocalizations.of(context)?.upload_your_document_add_signers_and_send_for_signatures_in_minutes ?? 'Upload your document, add signers and send for signatures in minutes.',
            onTap: () {
              Navigator.of(context).pop();
              ref
                  .read(envelopeActionsWidgetProvider.notifier)
                  .navigateToCreateEnveloe(context);
            },
          ),
          if(ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Free trial' && ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Basic')
          const SizedBox(height: 24),
          if(ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Free trial'&& ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Basic')
          Container(
            width: 335,
            height: 0.8,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  width: 0.8,
                  color: Colors.transparent,
                ),
              ),
              // if(ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Free trail' && ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Basic')
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFF666666),
                  Color(0xFFFFFFFF),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          if(ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Free trial' && ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Basic')
          const SizedBox(height: 24),
          if(ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Free trial' && ref.watch(authProvider).user!.profileDetailsEntity!.planName != 'Basic' )
          _buildActionItem(
            imageWidget: SvgPicture.asset(
              AppIcons.useTemplateIcon,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600, BlendMode.srcIn),
            ),
            title: AppLocalizations.of(context)?.use_templates ?? 'Use templates',
            description:
                AppLocalizations.of(context)?.use_templates_with_prepopulated_document_and_signer_placeholders_to_initiate_for_signature ?? 'Use templates with pre-populated document and signer placeholders to initiate for signature.',
            onTap: () {
              Navigator.of(context).pop();

              ref
                  .read(envelopeActionsWidgetProvider.notifier)
                  .navigateToTemplatesPage(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem({
    required Widget imageWidget,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          imageWidget,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.brandNeutral900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.brandNeutral600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
