import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:flutter/material.dart';

class WelcomePageFooter extends StatelessWidget {
  const WelcomePageFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 20.0),
      child: B4Regular(
        text: AppLocalizations.of(context)?.all_rights_reserved ?? "© eMudhra All Rights Reserved",
        color: AppColors.brandNeutral500,
      ),
    );
  }
}
