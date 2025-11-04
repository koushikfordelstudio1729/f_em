import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/constants/app_images.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommonSuccessWidget extends ConsumerWidget {
  final CommonResponseEntity entity;
  final String? status;

  const CommonSuccessWidget({super.key, required this.entity, this.status});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      child: Padding(
        padding:
            const EdgeInsetsDirectional.symmetric(vertical: 40, horizontal: 16),
        child: Column(children: [
          if (entity.messages[0].contains(AppLocalizations.of(context)!.recalled ?? 'Recalled') )
            Center(
              child: Image.asset(
                AppImages.recallCommonEnvelope,
                fit: BoxFit.cover,
                width: 107,
                height: 124,
              ),
            ),
            if (entity.messages[0].contains(AppLocalizations.of(context)!.inactive ?? 'Inactive') )
            Center(
              child: Image.asset(
                AppImages.markAsInactiveEnvelope,
                fit: BoxFit.cover,
                width: 107,
                height: 124,
              ),
            ),
          if(entity.messages[0].contains(AppLocalizations.of(context)!.reminder ?? 'Reminder'))
            Center(
              child: Image.asset(
                AppImages.sentReminder,
                fit: BoxFit.cover,
                width: 107,
                height: 124,
              ),
            ),
          const SizedBox(
            height: 10,
          ),
          if (entity.messages[0].contains(AppLocalizations.of(context)!.shared ?? 'shared'))
            Center(
              // child: B3Medium(text: 'Document shared successfully'),
              child: B3Medium(text: AppLocalizations.of(context)?.document_shared_successfully ?? 'Document shared successfully'),
            ),
          if (entity.messages[0].contains(AppLocalizations.of(context)!.recalled ?? 'Recalled'))
            Center(
              child: H2Bold(text: AppLocalizations.of(context)!.envelope_recalled ?? 'Envelope Recalled'),
            ),
          if (entity.messages[0].contains(AppLocalizations.of(context)!.inactive ?? 'Inactive'))
            Center(
              child: H2Bold(text: AppLocalizations.of(context)!.envelope_marked_inactive ?? 'Envelope marked inactive'),
            ),
          if (entity.messages[0].contains(AppLocalizations.of(context)!.reminder))
            Center(
              child: H2Bold(text: AppLocalizations.of(context)!.reminder_sent ?? 'Reminder sent'),
            ),
          const SizedBox(
            height: 25,
          ),
          if ((entity.messages[0].contains(AppLocalizations.of(context)!.recalled ?? 'Recalled') ||
              entity.messages[0].contains('Inactive'))  && status != 'Drafts' && status != 'Initiate')
            Center(
              child: B3Medium(
                  text:
                      AppLocalizations.of(context)!.we_have_let_participants_know_the_document_is_no_longer_available ?? 'We have let participants know the document is no longer available'),
            ),
          if (entity.messages[0].contains(AppLocalizations.of(context)!.reminder ?? 'Reminder'))
            Center(
                child: B3Medium(
                    text: AppLocalizations.of(context)!.the_recipient_will_be_notified_to_sign_the_document ?? 
                        'The recipient will be notified to sign the document')),
          const SizedBox(
            height: 25,
          ),
          SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                    label: AppLocalizations.of(context)!.got_it ?? 'Got it',
                    onPressed: () {
              if (!entity.messages[0].contains(AppLocalizations.of(context)!.reminder ?? 'Reminder')) {
                  ref.refresh(waitingforOthersListProvider);
                  ref.invalidate(otherActionsPageProvider);
                  ref.refresh(draftsListProvider);
                }
                Future.delayed(Duration(milliseconds: 500), () {

                Navigator.pop(context);
                });
                    }),
              ),
        ]),
      ),
    );
  }
}
