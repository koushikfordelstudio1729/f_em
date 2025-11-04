import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/card_list_tile.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/widgets/empty_screen_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/enable_location_services_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/location_ask_widget.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/outside_geofencing_area_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/presenters/providers/notification_service_provider.dart';
import '../../../../../home_page/app/providers/geo_fence_provider.dart';
import '../../../../../home_page/app/providers/home_page_provider.dart';
import '../../../providers/envelope_count_provider.dart';
import '../../../providers/envelope_list_provider.dart';
import '../common_widgets/envelopes_header.dart';

const String status = 'Drafts';

class DraftsEnvelopesWidget extends ConsumerStatefulWidget {
  const DraftsEnvelopesWidget({super.key});
  @override
  DraftsWidgetState createState() => DraftsWidgetState();
}

class DraftsWidgetState extends ConsumerState<DraftsEnvelopesWidget> {
  late ScrollController _scrollController;
  final GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;

  bool _isLoading = false;

  void _handleDocumentTap(
      int documentId, WidgetRef ref, BuildContext context) async {
    setState(() {
      _isLoading = true;
    });

    final isConnected = ref.watch(connectivityNotifierProvider);
    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    } else {
      await ref
          .read(homePageProvider.notifier)
          .handleDraftClick(documentId, ref, context);
      setState(() {
        _isLoading = false;
      });
    }
  }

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

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.addListener(() {
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent * 0.8) {
          final draftsListState = ref.read(draftsListProvider);
          if (!draftsListState.isLoading) {
            // Trigger pagination
            ref
                .read(draftsListProvider.notifier)
                .getDraftsList(ref.read(mainheaderUpdateProvider)!);
          }
        }
      });
    });

    _searchController.addListener(() {
      ref
          .read(searchProvider.notifier)
          .updateSearchQuery(_searchController.text);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey key = GlobalKey();
    final searchState = ref.watch(searchProvider);
    final getDraftslistState = ref.watch(draftsListProvider);

    List<EnvelopeDataEntity>? filteredDraftsEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? getDraftslistState.entitiesList!
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : getDraftslistState.entitiesList;

    if (getDraftslistState.isLoading && getDraftslistState.isEmpty) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Envelopesheader(
                  isBulkSignNeeded: false,
                  header_status: status,
                  editButtonKey: _editButtonKey,
                  entities: getDraftslistState.entitiesList!,
                  allEntities: const [],
                  isSearchActive: _isSearchActive,
                  searchController: _searchController,
                  onSearchTap: () {
                    setState(() {
                      _isSearchActive = !_isSearchActive;
                      if (!_isSearchActive) {
                        _searchController.clear();
                        ref.read(searchProvider.notifier).resetSearch();
                      }
                    });
                  },
                ),
                Expanded(
                  child: getDraftslistState.entitiesList!.isNotEmpty
                      ? ListView.builder(
                          padding: const EdgeInsets.only(bottom: 100),
                          controller: _scrollController,
                          itemCount: filteredDraftsEnvelopes!.length +
                              (getDraftslistState.isLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < filteredDraftsEnvelopes.length) {
                              return Container(
                                width: double.infinity, // Ensures full width
                                child: ListTile(
                                  contentPadding:
                                      EdgeInsets.zero, // Removes padding
                                  onTap: () {
                                    final isConnected =
                                        ref.watch(connectivityNotifierProvider);
                                    if (!isConnected) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                        ref
                                            .read(notificationServiceProvider)
                                            .showOfflineMessage(
                                          context,
                                          onRetry: () {
                                            print('Retrying connection...');
                                          },
                                        );
                                      });
                                    } else {
                                      final geoFenceStatus =
                                          ref.watch(geofenceStatusProvider);

                                      print(
                                          'Click SigningDocumentWIdget on HomePage - geoFenceStatus: $geoFenceStatus');

                                      switch (geoFenceStatus.status) {
                                        case GeoFenceStatus.noGeofenceRequired:
                                        case GeoFenceStatus.withinGeofence:
                                          _handleDocumentTap(
                                            filteredDraftsEnvelopes[index]
                                                .documentId!,
                                            ref,
                                            context,
                                          );
                                          break;

                                        case GeoFenceStatus.outsideGeofence:
                                          openCustomBottomSheet(
                                            context: context,
                                            child:
                                                const OutsideGeofencingAreaWidget(),
                                          );
                                          break;

                                        case GeoFenceStatus.permissionNeeded:
                                          showLocationPermissionDialog();
                                          break;

                                        case GeoFenceStatus.serviceDisabled:
                                          openCustomBottomSheet(
                                            context: context,
                                            child:
                                                const EnableLocationServicesWidget(),
                                          );
                                          break;

                                        case GeoFenceStatus.locationUnavailable:
                                        case GeoFenceStatus.initializing:
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const InfoSnackbarWidget(
                                                    message:
                                                        'Fetching your location, please wait...')
                                                .createSnackBar(),
                                          );
                                          break;
                                      }
                                    }
                                  },
                                  title: SizedBox(
                                    width:
                                        double.infinity, // Ensures full width
                                    child: CardListTile(
                                      entity: filteredDraftsEnvelopes[index],
                                      status: AppLocalizations.of(context)!
                                              .drafts ??
                                          'Drafts',
                                    ),
                                  ),
                                ),
                              );
                            }
                            return const Center(child: BackdropLoader());
                          },
                        )
                      : Center(
                          child: EmptyScreenWidget(
                            status: AppLocalizations.of(context)!.drafts ??
                                'Drafts',
                          ),
                        ),
                ),
              ],
            ),
            if (_isLoading)
              const Center(
                child: BackdropLoader(),
              ),
          ],
        ),
      ),
    );
  }
}
