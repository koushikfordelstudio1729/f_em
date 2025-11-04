import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class OutsideGeofencingAreaWidget extends ConsumerWidget {
  const OutsideGeofencingAreaWidget({super.key});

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
            child: SvgPicture.asset(
              AppImages.outofgeofenceImage,
            ),
          ),
          const SizedBox(height: 25.0),
          H2Medium(
            text: 'Outside Geofencing Area',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4.0),
          B3Medium(
            text: 'You must be within the geofence area to sign documents',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: SolidButtonWidget(
                  onPressed: () async {
                    Navigator.of(context).pop();
                  },
                  label: 'Okay',
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
