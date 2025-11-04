import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/isfreetrial_provider.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/trial_list_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FreeTrialComponent extends ConsumerWidget {
  const FreeTrialComponent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final freeTrailViewModel = ref.watch(freeTrialProvider.notifier);

    final List<TrialListItemWidget> trialListItems = [
      TrialListItemWidget(
        text: AppLocalizations.of(context)?.no_of_documents_signed_per_month ??
            '10 documents signed per month',
        iconPath: AppIcons.documentsIcon,
      ),
      TrialListItemWidget(
        text: AppLocalizations.of(context)?.upload_sign_multiple_document ??
            'Upload & Sign Multiple documents',
        iconPath: AppIcons.fileUploadIcon,
      ),
      TrialListItemWidget(
        text: AppLocalizations.of(context)?.download_view_attachment ??
            'Download and View Attachments',
        iconPath: AppIcons.docStoreIcon,
      ),
      TrialListItemWidget(
        text: AppLocalizations.of(context)?.profile_management ??
            'Profile Management',
        iconPath: AppIcons.profileManagementIcon,
      ),
      TrialListItemWidget(
        text: AppLocalizations.of(context)?.activity_logs ?? 'Activity Logs',
        iconPath: AppIcons.activityLogsIcon,
      ),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.only(
          start: 16.0,
          end: 16.0,
          top: 16.0,
          bottom: 16.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 125.0,
              child: SvgPicture.asset('assets/images/tryFreeEmsigner.svg'),
            ),
            const SizedBox(height: 16.0),
            H2Medium(
              text:
                  AppLocalizations.of(context)?.try_emSigner_free_for_14_days ??
                      'Try emSigner free for 14 days', textAlign: TextAlign.left,
            ),
            const SizedBox(height: 4.0),
            B3Medium(
              text:
                  '${AppLocalizations.of(context)?.unlock_all_the_features_of_emSigner_to_experience_a ?? 'Unlock all the features of emSigner to experience a'} '
                  '${AppLocalizations.of(context)?.seamless_document_signing_process ?? 'seamless document signing process'}',
              color: AppColors.brandNeutral600,
            ),
            const SizedBox(height: 24.0),
            ...trialListItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return [
                item,
                if (index < trialListItems.length - 1)
                  const SizedBox(height: 12.0),
              ];
            }).expand((x) => x),
            const SizedBox(height: 40.0),
            SizedBox(
              width: double.infinity,
              height: 48.0,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: AppColors.brandPrimary600,
                  ),
                  backgroundColor: AppColors.brandPrimary600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  freeTrailViewModel.setFirstViewComplete();
                },
                child: H4Medium(
                  text: "Start a free trial",
                  color: AppColors.brandPrimary50,
                ),
              ),
            ),
            const SizedBox(height: 12.0),
            B4Medium(
              text: AppLocalizations.of(context)?.credit_card_is_not_required ??
                  'Credit card is not required',
              color: AppColors.brandNeutral500,
            ),
          ],
        ),
      ),
    );
  }
}
