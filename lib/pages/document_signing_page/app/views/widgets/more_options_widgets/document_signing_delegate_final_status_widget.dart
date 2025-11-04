import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/widgets/attachments_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DocumentSigningDelegateFinalStatusWidget extends StatelessWidget {
  const DocumentSigningDelegateFinalStatusWidget({super.key});

  void _handleOkayPressed() {
    // Handle okay button press and close the bottom sheet
  }

  @override
  Widget build(BuildContext context) {
    return DocumentSigningAttachmentsInfoWidget(
      title: AppLocalizations.of(context)?.delegated_the_signature_to_jane_doe ?? 'Delegated the signature to Jane Doe\n(jane.doe@example.com)',
      imageAssetPath: 'assets/images/delegate-attachment.png',
      onOkayPressed: _handleOkayPressed,
      label: 'Okay',
    );
  }
}
