import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../../commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmptyScreenWidget extends StatelessWidget {
  final String? status;
  const EmptyScreenWidget({super.key, this.status});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AppIcons.noEnvelopeIcon,
          width: 108,
          height: 125,
        ),
        const SizedBox(
          height: 3,
        ),
        if(status == AppLocalizations.of(context)!.need_your_signature)
        H4Medium(text: AppLocalizations.of(context)!.no_envelopes_to_sign ?? 'No envelopes to sign'),
        if(status != AppLocalizations.of(context)!.need_your_signature)
        H4Medium(text: AppLocalizations.of(context)!.no_envelopes_to_show ?? 'No envelopes to show')
        
      ],
    );
  }
}
