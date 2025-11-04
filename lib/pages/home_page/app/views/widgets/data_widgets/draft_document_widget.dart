import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/enable_location_services_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/location_ask_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/outside_geofencing_area_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import '../../../providers/geo_fence_provider.dart';

class DraftDocumentWidget extends ConsumerWidget {
  final EnvelopeDataEntity draft;
  const DraftDocumentWidget({super.key, required this.draft});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inputFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
    final dateFormat = DateFormat('MMM dd, yyyy');

    final homePageViewModel = ref.read(homePageProvider.notifier);
    ref.watch(homePageProvider);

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

    void handleDocumentTap() async {
      final geoFenceStatus = ref.watch(geofenceStatusProvider);

      print(
          'Click SigningDocumentWIdget on HomePage - geoFenceStatus: $geoFenceStatus');

      switch (geoFenceStatus.status) {
        case GeoFenceStatus.noGeofenceRequired:
        case GeoFenceStatus.withinGeofence:
          await homePageViewModel.handleDraftClick(
            draft.documentId!,
            ref,
            context,
          );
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
      onTap: handleDocumentTap,
      child: Container(
        width: 300.0,
        padding: const EdgeInsets.fromLTRB(10, 16, 10, 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F8FF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD6E2FF)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1C1B4BB9),
              spreadRadius: 0,
              blurRadius: 12,
              offset: Offset(0, 4), // changes position of shadow
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              AppIcons.newDraftIcon,
              width: 20,
              height: 20,
            ),
            const SizedBox(height: 8),
            B2Medium(
              text: draft.displayName ??
                  AppLocalizations.of(context)?.no_name ??
                  'No Name',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            B4Medium(
              text:
                  '${AppLocalizations.of(context)?.created_on ?? "created on"} ${dateFormat.format(
                inputFormat.parse(
                  draft.uploadTime ?? DateTime.now().toString(),
                ),
              )}',
              color: AppColors.brandNeutral600,
            ),
          ],
        ),
      ),
    );
  }
}
