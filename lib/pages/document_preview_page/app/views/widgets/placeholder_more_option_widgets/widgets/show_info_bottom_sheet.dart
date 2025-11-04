import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_info_widget.dart';

class ShowInfoBottomSheet {
  static void show(BuildContext context, String infoText) {
    openCustomBottomSheet(
      context: context,
      child: MoreOptionsInfoWidget(
        infoText: infoText,
        onOkayPressed: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
