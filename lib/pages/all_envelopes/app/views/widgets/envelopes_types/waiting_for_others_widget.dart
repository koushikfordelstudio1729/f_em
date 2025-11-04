import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/card_list_tile.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_row_for_first_view_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelopes_header.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/widgets/empty_screen_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../providers/envelope_count_provider.dart';
import '../../../providers/envelope_list_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WaitingForOthersWidget extends ConsumerStatefulWidget {
  const WaitingForOthersWidget({super.key});

  @override
  _WaitingForOthersWidgetState createState() => _WaitingForOthersWidgetState();
}

class _WaitingForOthersWidgetState
    extends ConsumerState<WaitingForOthersWidget> {
  late ScrollController _scrollController;
  GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    final viewModel = ref.read(waitingforOthersListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newEndDate: "",
        newExpiryEndDate: "",
        newExpiryStartDate: "",
        newStartDate: "",
        newCategoryName: "",
        newLastSignedBy: "");
    // Add listener to trigger pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final waitingforOthersListState =
            ref.read(waitingforOthersListProvider);
        if (!waitingforOthersListState.isLoading) {
          // Trigger pagination
          ref
              .read(waitingforOthersListProvider.notifier)
              .getWaitingforOthersList(ref.read(mainheaderUpdateProvider)!);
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
    final waitingforOthersListState = ref.watch(waitingforOthersListProvider);
    final GlobalKey key = GlobalKey();
    final searchState = ref.watch(searchProvider);
    List<EnvelopeDataEntity>? filteredWaitingForOthersEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? waitingforOthersListState.entitiesList!
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : waitingforOthersListState.entitiesList;

    if (waitingforOthersListState.isLoading &&
        waitingforOthersListState.isEmpty) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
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
                      header_status:
                          AppLocalizations.of(context)!.waiting_for_others ??
                              'Waiting for others',
                      editButtonKey: _editButtonKey,
                      entities: waitingforOthersListState.entitiesList,
                      allEntities: [],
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
                  if (waitingforOthersListState.entitiesList.isNotEmpty)
                    EnvelopeFirstViewWidget(
                      status_str:
                          AppLocalizations.of(context)!.waiting_for_others ??
                              'Waiting for others',
                    ),
                  //  showingListItemsInBody()

                  waitingforOthersListState.entitiesList.isNotEmpty
                      ? Expanded(
                          child: ListView.builder(
                            controller: _scrollController,
                            itemCount: filteredWaitingForOthersEnvelopes
                                    .length +
                                (waitingforOthersListState.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index <
                                  filteredWaitingForOthersEnvelopes.length) {
                                // Render list item
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: CardListTile(
                                    entity: filteredWaitingForOthersEnvelopes[
                                        index],
                                    status: AppLocalizations.of(context)!
                                            .co_sign_pending ??
                                        'Cosign-Pending',
                                  ),
                                );
                              }
                              // Show loading spinner for pagination
                              return const Center(child: BackdropLoader());
                            },
                          ),
                        )
                      : Expanded(
                          child: Center(
                              child: EmptyScreenWidget(
                                  status: AppLocalizations.of(context)!
                                          .waiting_for_others ??
                                      'Waiting for others'))),
                ],
              )),
        ));
  }
}
