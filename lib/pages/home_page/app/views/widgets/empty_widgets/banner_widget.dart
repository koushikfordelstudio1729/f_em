import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BannerWidget extends StatelessWidget {
  const BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(
        vertical: 24.0,
        horizontal: 16.0,
      ),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8.0),
              topRight: Radius.circular(8.0),
            ),
            child: Image.asset(
              AppImages.homeBanner,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H2Medium(text: AppLocalizations.of(context)?.home ?? "Home"),
                const SizedBox(height: 2),
                B4Medium(
                  text: AppLocalizations.of(context)
                          ?.this_is_the_place_where_you_can_track_and_manage_all_the_envelopes_you_have_signed_or_initiated ??
                      "This is the place where you can track and manage all the envelopes you have signed or initiated",
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
