import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/card_list_tile.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelopes_header.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../providers/envelope_count_provider.dart';
import '../../../providers/envelope_list_provider.dart';
import '../../../providers/other_actions_provider.dart';
import '../common_widgets/common_row_for_first_view_widget.dart';
import 'widgets/empty_screen_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String status = 'Declined';

class DeclinedEnvelopeWidget extends ConsumerStatefulWidget {
  const DeclinedEnvelopeWidget({super.key});

  @override
  _DeclinedWidgetState createState() => _DeclinedWidgetState();
}

class _DeclinedWidgetState extends ConsumerState<DeclinedEnvelopeWidget> {
  late ScrollController _scrollController;
  GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    final viewModel = ref.read(declinedListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",
        newCategoryName: "",
        newDeclinedBy: "",
        newDeclinedDate: "",
        newDeclinedEndDate: "",
        newEndDate: "",
        newExpiryEndDate: "",
        newExpiryStartDate: "");

    // Add listener to trigger pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final declinedListState = ref.read(declinedListProvider);
        if (!declinedListState.isLoading) {
          // Trigger pagination
          ref
              .read(declinedListProvider.notifier)
              .getDeclinedList(ref.read(mainheaderUpdateProvider)!);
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
    final declinedListState = ref.watch(declinedListProvider);
    final searchState = ref.watch(searchProvider);

// Filter the list based on the search query
    List<EnvelopeDataEntity> filteredDeclinedEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? declinedListState.entitiesList
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : declinedListState.entitiesList;

    final GlobalKey key = GlobalKey();

    if (declinedListState.isLoading && declinedListState.isEmpty) {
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
                      editButtonKey: _editButtonKey,
                      header_status: status,
                      entities: declinedListState.entitiesList!,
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
                  if (declinedListState.entitiesList.isNotEmpty)
                    EnvelopeFirstViewWidget(
                      status_str:
                          AppLocalizations.of(context)!.declined ?? 'Declined',
                    ),
                  //  showingListItemsInBody();
                  declinedListState.entitiesList.isNotEmpty
                      ? Expanded(
                          child: ListView.builder(
                            controller: _scrollController,
                            itemCount: filteredDeclinedEnvelopes.length +
                                (declinedListState.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index < filteredDeclinedEnvelopes.length) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: CardListTile(
                                    entity: filteredDeclinedEnvelopes[index],
                                    status: AppLocalizations.of(context)!
                                            .declined ??
                                        'Declined',
                                  ),
                                );
                              }
                              return const Center(child: BackdropLoader());
                            },
                          ),
                        )
                      : Expanded(
                          child: Center(
                          child: EmptyScreenWidget(
                              status: AppLocalizations.of(context)!.declined ??
                                  'Declined'),
                        ))
                ],
              )),
        ));
  }
}
