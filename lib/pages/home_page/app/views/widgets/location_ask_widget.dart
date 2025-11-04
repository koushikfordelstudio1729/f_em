import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class LocationAskWidget extends ConsumerWidget {
  const LocationAskWidget({super.key});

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
            text: 'Location Permission Required',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4.0),
          B3Medium(
            text:
                'To use document signing features, we need your location to verify you\'re in an authorized area. '
                'Please grant location permission to continue.',
            textAlign: TextAlign.center,
            color: AppColors.brandNeutral600,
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
                    final success = await ref
                        .read(locationControllerProvider.notifier)
                        .requestPermission();
                    print('success - $success');
                    print('context.mounted - ${context.mounted}');
                    if (!success && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const ErrorSnackbarWidget(
                                message:
                                    'Location permission is needed for document signing features')
                            .createSnackBar(),
                      );
                    }
                  },
                  label: 'Grant Permission',
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
