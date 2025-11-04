import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/widgets/empty_screen_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../providers/envelope_count_provider.dart';
import '../../../providers/envelope_list_provider.dart';
import '../common_widgets/card_list_tile.dart';
import '../common_widgets/common_row_for_first_view_widget.dart';
import '../common_widgets/envelopes_header.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String status = 'Inactive';

class InactiveEnvelopesWidget extends ConsumerStatefulWidget {
  const InactiveEnvelopesWidget({super.key});

  _InactiveEnvelopesWidgetState createState() =>
      _InactiveEnvelopesWidgetState();
}

class _InactiveEnvelopesWidgetState
    extends ConsumerState<InactiveEnvelopesWidget> {
  GlobalKey _editButtonKey = GlobalKey();
  late TextEditingController _searchController;
  bool _isSearchActive = false;

  late ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    final viewModel = ref.read(inactiveListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",
        newCategoryName: "",
        newEndDate: "",
        newExpiryEndDate: "",
        newExpiryStartDate: "",
        newInactiveDate: "",
        newInactiveEndDate: "");

    // Add listener to trigger pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final getinactivelistState = ref.read(inactiveListProvider);
        if (!getinactivelistState.isLoading) {
          // Trigger pagination
          ref
              .read(inactiveListProvider.notifier)
              .getInactiveList(ref.read(mainheaderUpdateProvider)!);
        }
      }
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
    final getinactivelistState = ref.watch(inactiveListProvider);
    final searchState = ref.watch(searchProvider);

    List<EnvelopeDataEntity>? filteredInactiveEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? getinactivelistState.entitiesList!
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : getinactivelistState.entitiesList;

    if (getinactivelistState.isLoading && getinactivelistState.isEmpty) {
      return const Scaffold(
          body: Center(
        child: BackdropLoader(),
      ));
    }
    return WillPopScope(
        onWillPop: () async {
          ref.read(countProvider.notifier).reset();
          ClearDataUtility.clearFilterData(ref);
          return true; // Allow the back navigation
        },
        child: Scaffold(
          backgroundColor: AppColors.white,
          body: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Envelopesheader(
                      isBulkSignNeeded: false,
                      header_status: status,
                      entities: [],
                      allEntities: [],
                      editButtonKey: _editButtonKey,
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
                      }),
                  if (getinactivelistState.entitiesList!.isNotEmpty)
                    EnvelopeFirstViewWidget(status_str: AppLocalizations.of(context)!.inactive ?? 'Inactive',),
                  // getinactivelistState.entitiesList!.isNotEmpty
                  //     ? EnvelopeFirstViewWidget(
                  //         status_str: AppLocalizations.of(context)!.inactive ?? 'Inactive',
                  //       )
                  //     : EnvelopeFirstViewWidget(
                  //         status_str: '',
                  //       ),
                  //  showingListItemsInBody();
                  getinactivelistState.entitiesList!.isNotEmpty
                      ? Expanded(
                          child: ListView.builder(
                          controller: _scrollController,
                          // padding: const EdgeInsetsDirectional.all(16.0),
                          itemCount: filteredInactiveEnvelopes!.length +
                              (getinactivelistState.isLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < filteredInactiveEnvelopes.length) {
                              return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                              child: CardListTile(
                                  entity: filteredInactiveEnvelopes[index],
                                  status:
                                      AppLocalizations.of(context)!.inactive ??
                                          'Inactive'),
                              );
                            }
                          },
                        ))
                      : Expanded(
                          child: Center(
                              child: EmptyScreenWidget(
                                  status:
                                      AppLocalizations.of(context)!.inactive ??
                                          'Inactive'))),
                ],
              )),
        ));
  }
}
