import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/geo_fence_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/bottom_nav_viewmodel.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/enable_location_services_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/location_ask_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/outside_geofencing_area_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';

class CenterAddButtonWidget extends ConsumerWidget {
  final BottomNavViewModel navViewModel;
  final GlobalKey? buttonKey;
  final bool hasWhiteBorder;
  final bool disableTap;

  const CenterAddButtonWidget(
      {super.key,
      required this.navViewModel,
      this.buttonKey,
      this.hasWhiteBorder = false,
      this.disableTap = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final geoFenceStatus = ref.watch(geofenceStatusProvider);

    Future<void> showLocationPermissionDialog() async {
      final permissionStatus = await Geolocator.checkPermission();
      if (permissionStatus == LocationPermission.denied ||
          permissionStatus == LocationPermission.deniedForever) {
        openCustomBottomSheet(
          context: context,
          child: const LocationAskWidget(),
        );
      } else {
        // Permission already granted, just need to wait for location
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const InfoSnackbarWidget(
                    message:
                        'Location permission is already granted, initializing location...')
                .createSnackBar(),
          );
        }
      }
    }

    void showOutsideGeoFencing() {
      openCustomBottomSheet(
        context: context,
        child: const OutsideGeofencingAreaWidget(),
      );
    }

    void onButtonPressed() async {
      if (disableTap) return;

      print('Click Add Button on HomePage - geoFenceStatus: $geoFenceStatus');

      switch (geoFenceStatus.status) {
        case GeoFenceStatus.noGeofenceRequired:
        case GeoFenceStatus.withinGeofence:
          // User can proceed
          navViewModel.onAddButtonPressed(context);
          break;

        case GeoFenceStatus.outsideGeofence:
          showOutsideGeoFencing();
          break;

        case GeoFenceStatus.permissionNeeded:
          showLocationPermissionDialog();
          break;

        case GeoFenceStatus.serviceDisabled:
          openCustomBottomSheet(
            context: context,
            child: const EnableLocationServicesWidget(),
          );
          break;

        case GeoFenceStatus.locationUnavailable:
        case GeoFenceStatus.initializing:
          ScaffoldMessenger.of(context).showSnackBar(
            const InfoSnackbarWidget(
                    message: 'Fetching your location, please wait...')
                .createSnackBar(),
          );
          break;
      }
    }

    return GestureDetector(
      onTap: onButtonPressed,
      child: Container(
        key: buttonKey,
        width: 64,
        height: 64,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: hasWhiteBorder ? Colors.white : Colors.transparent),
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(1000),
            color: AppColors.brandPrimary600,
          ),
          child: SvgPicture.asset(
            AppIcons.addIcon,
            width: 16,
            height: 16,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
