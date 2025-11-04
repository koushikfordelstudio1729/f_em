import 'package:app_settings/app_settings.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/geo_fence_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class EnableLocationServicesWidget extends ConsumerWidget {
  const EnableLocationServicesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: 16.0,
        end: 16.0,
        top: 16.0,
        bottom: 6.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 125.0,
            child: SvgPicture.asset(AppImages.enablelocationImage),
          ),
          const SizedBox(height: 25.0),
          H2Medium(
            text: 'Location Service Disabled',
            textAlign: TextAlign.center,
            color: AppColors.stateRed500,
          ),
          const SizedBox(height: 4.0),
          B3Medium(
            text:
                'Please enable location services in your device settings to use signing features',
            textAlign: TextAlign.center,
            color: AppColors.stateRed800,
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  onPressed: () async {
                    Navigator.of(context).pop();
                  },
                  label: 'Cancel',
                ),
              ),
              const SizedBox(width: 12), // Spacer
              Expanded(
                child: SolidButtonWidget(
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await AppSettings.openLocationSettings();

                    ref.invalidate(locationControllerProvider);
                    ref.invalidate(currentLocationProvider);

                    // Now that we've invalidated the dependencies, also invalidate the geofenceStatusProvider
                    ref.invalidate(geofenceStatusProvider);

                    // Optionally, you can force a location refresh here
                    ref
                        .read(locationControllerProvider.notifier)
                        .reinitializeLocation();
                  },
                  label: 'Enable Location',
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
