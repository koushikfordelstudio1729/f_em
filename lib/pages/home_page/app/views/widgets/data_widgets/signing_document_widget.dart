import 'dart:convert';

import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/geo_fence_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/enable_location_services_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/location_ask_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/outside_geofencing_area_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

final thumbnailCacheProvider =
    StateProvider.family<String?, int>((ref, documentId) => null);

class SigningDocumentWidget extends ConsumerStatefulWidget {
  final EnvelopeDataEntity envelopesToSign;
  const SigningDocumentWidget({super.key, required this.envelopesToSign});
  @override
  ConsumerState<SigningDocumentWidget> createState() =>
      _SigningDocumentWidgetState();
}

class _SigningDocumentWidgetState extends ConsumerState<SigningDocumentWidget> {
  late Future<void> _thumbnailFuture;

  @override
  void initState() {
    super.initState();
    _thumbnailFuture = _initializeThumbnail();
  }

  Future<void> _initializeThumbnail() async {
    if (widget.envelopesToSign.documentId == null) return;

    // Check if thumbnail is already cached
    final cachedThumbnail =
        ref.read(thumbnailCacheProvider(widget.envelopesToSign.documentId!));
    if (cachedThumbnail != null) return;

    // If not cached and there's a thumbnailBase64, fetch it
    if (widget.envelopesToSign.thumbnailBase64 != null &&
        widget.envelopesToSign.thumbnailBase64!.isNotEmpty) {
      final thumbnail = await ref
          .read(homePageProvider.notifier)
          .getThumbnailImage(widget.envelopesToSign.documentId!);

      // Cache the result
      ref
          .read(thumbnailCacheProvider(widget.envelopesToSign.documentId!)
              .notifier)
          .state = thumbnail;
    }
  }

  Widget _buildThumbnailWidget() {
    if (widget.envelopesToSign.thumbnailBase64 == null ||
        widget.envelopesToSign.thumbnailBase64!.isEmpty ||
        widget.envelopesToSign.documentId == null) {
      return Center(child: B4Medium(text: 'Preview unavailable'));
    }

    final cachedThumbnail =
        ref.watch(thumbnailCacheProvider(widget.envelopesToSign.documentId!));

    if (cachedThumbnail == null) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.brandNeutral200),
      );
    }

    return Image.memory(
      base64Decode(cachedThumbnail),
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) {
        return Center(child: B4Medium(text: 'Preview unavailable'));
      },
    );
  }

  void _handleDocumentTap() async {
    final geoFenceStatus = ref.watch(geofenceStatusProvider);

    print(
        'Click SigningDocumentWIdget on HomePage - geoFenceStatus: $geoFenceStatus');

    switch (geoFenceStatus.status) {
      case GeoFenceStatus.noGeofenceRequired:
      case GeoFenceStatus.withinGeofence:
        // User can proceed to signing
        context.pushNamed(
          'DocumentSigningPage',
          pathParameters: {
            'workflowId': widget.envelopesToSign.workFlowId.toString()
          },
          queryParameters: {
            'templateId': widget.envelopesToSign.templateId.toString(),
          },
        );
        break;

      case GeoFenceStatus.outsideGeofence:
        _showOutsideGeoFencing();
        break;

      case GeoFenceStatus.permissionNeeded:
        _showLocationPermissionDialog();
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

  void _showLocationPermissionDialog() async {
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

  void _showOutsideGeoFencing() {
    openCustomBottomSheet(
      context: context,
      child: const OutsideGeofencingAreaWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy • HH:mm:ss');
    final inputFormat = DateFormat('dd/MM/yyyy HH:mm:ss');

    return GestureDetector(
      onTap: _handleDocumentTap,
      child: Container(
        width: 310,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0x331B4BB9),
              offset: Offset(0, 4),
              blurRadius: 13,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(8)),
                child: Container(
                  width: double.maxFinite,
                  height: 216,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                  ),
                  child: FutureBuilder(
                    future: _thumbnailFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(
                              color: AppColors.brandNeutral200),
                        );
                      }
                      return _buildThumbnailWidget();
                    },
                  ),
                ),
              ),
            ),
            Container(
              width: double.maxFinite,
              height: 90,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8F1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B2Medium(
                    text: widget.envelopesToSign.displayName ??
                        AppLocalizations.of(context)?.no_name ??
                        'No name',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  B4Medium(
                    text:
                        '${AppLocalizations.of(context)?.initiated_by ?? "Initiated by"} ${widget.envelopesToSign.initiatedBy ?? AppLocalizations.of(context)?.someone ?? 'Someone'}',
                    color: AppColors.brandNeutral600,
                  ),
                  const SizedBox(height: 4),
                  B4Medium(
                    text: dateFormat.format(
                      inputFormat.parse(
                        widget.envelopesToSign.uploadTime ??
                            DateTime.now().toString(),
                      ),
                    ),
                    color: AppColors.brandNeutral600,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
