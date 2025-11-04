import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/card_list_tile.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../providers/envelope_count_provider.dart';
import '../../../providers/envelope_list_provider.dart';
import '../../../providers/other_actions_provider.dart';
import '../common_widgets/common_row_for_first_view_widget.dart';
import '../common_widgets/envelopes_header.dart';
import 'widgets/empty_screen_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RecalledWidget extends ConsumerStatefulWidget {
  const RecalledWidget({super.key});

  @override
  _RecalledWidgetState createState() => _RecalledWidgetState();
}

class _RecalledWidgetState extends ConsumerState<RecalledWidget> {
  late ScrollController _scrollController;
  GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    final viewModel = ref.read(recalledListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",
        newCategoryName: "",
        newEndDate: "",
        newExpiryEndDate: "",
        newExpiryStartDate: "",
        newRecalledBy: "",
        newRecalledDate: "",
        newRecalledEndDate: "");

    // Add listener to trigger pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final recalledListState = ref.read(recalledListProvider);
        if (!recalledListState.isLoading) {
          // Trigger pagination
          ref
              .read(recalledListProvider.notifier)
              .getRecalledList(ref.read(mainheaderUpdateProvider)!);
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
    final getRecalledListState = ref.watch(recalledListProvider);
    final viewModel = ref.read(otherActionsPageProvider.notifier);
    final state = ref.watch(otherActionsPageProvider);
    final GlobalKey key = GlobalKey();
    final searchState = ref.watch(searchProvider);

    // Filter the list based on the search query
    List<EnvelopeDataEntity> filteredRecalledEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? getRecalledListState.entitiesList
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : getRecalledListState.entitiesList;

    if (getRecalledListState.isLoading && getRecalledListState.isEmpty) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
    } else {}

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
                          AppLocalizations.of(context)!.recalled ?? 'Recalled',
                      editButtonKey: _editButtonKey,
                      entities: getRecalledListState.entitiesList,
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
                  if (getRecalledListState.entitiesList.isNotEmpty)
                    EnvelopeFirstViewWidget(
                      status_str:
                          AppLocalizations.of(context)!.recalled ?? 'Recalled',
                    ),
                  //  showingListItemsInBody();

                  getRecalledListState.entitiesList.isNotEmpty
                      ? Expanded(
                          child: ListView.builder(
                            controller: _scrollController,
                            itemCount: filteredRecalledEnvelopes.length +
                                (getRecalledListState.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index < filteredRecalledEnvelopes.length) {
                                // Render list item
                                return GestureDetector(
                                  onTap: () {
                                    viewModel.getRemarks(
                                        context,
                                        getRecalledListState
                                            .entitiesList[index].workFlowId!,
                                        AppLocalizations.of(context)!.recalled,
                                        false,
                                        ref);
                                  },
                                  onLongPress: () {
                                    // Navigator.of(context).push(
                                    //   MaterialPageRoute(
                                    //     builder: (context) => EnvelopeDetailsWidget(
                                    //         envelopeDataEntity: getRecalledListState
                                    //             .entitiesList[index],
                                    //         status: status),
                                    //   ),
                                    // );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: CardListTile(
                                      entity: filteredRecalledEnvelopes[index],
                                      status: AppLocalizations.of(context)!
                                              .recalled ??
                                          'Recalled',
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        )
                      : Expanded(
                          child: Center(
                              child: EmptyScreenWidget(
                                  status:
                                      AppLocalizations.of(context)!.recalled ??
                                          'Recalled'))),
                ],
              )),
        ));
  }
}
