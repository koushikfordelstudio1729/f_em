import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_row_for_first_view_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelopes_header.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../providers/envelope_count_provider.dart';
import '../common_widgets/card_list_tile.dart';
import 'widgets/empty_screen_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String status = 'Completed';

class CompletedWidget extends ConsumerStatefulWidget {
  const CompletedWidget({super.key});

  @override
  _CompletedWidgetState createState() => _CompletedWidgetState();
}

class _CompletedWidgetState extends ConsumerState<CompletedWidget> {
  late ScrollController _scrollController;
  GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _searchController = TextEditingController();
    final viewModel = ref.read(completedListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",
        newCategoryName: "",
        newCompletedStartDate: "",
        newCompletedEndDate: "",
        newEndDate: "",
        newExpiryStartDate: "",
        newExpiryEndDate: "");

    // Add listener to trigger pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final completedListState = ref.read(completedListProvider);
        if (!completedListState.isLoading) {
          // Trigger pagination
          ref
              .read(completedListProvider.notifier)
              .getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);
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
    final GlobalKey key = GlobalKey();
    final completedListState = ref.watch(completedListProvider);
    final searchState = ref.watch(searchProvider);
    // final documentViewerState = ref.watch(documentDetailsProvider);

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ClearDataUtility.clearFilterData(ref);
    // });
    // Filter the list based on the search query
    List<EnvelopeDataEntity> filteredCompletedEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? completedListState.entitiesList
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : completedListState.entitiesList;

    if (completedListState.isLoading && completedListState.isEmpty) {
      return const Scaffold(
        body: Center(child: BackdropLoader()),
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
                    header_status: status,
                    entities: completedListState.entitiesList!,
                    editButtonKey: _editButtonKey,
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
                    }),
                if (completedListState.entitiesList.isNotEmpty)
                  EnvelopeFirstViewWidget(status_str: status),
                completedListState.entitiesList.isNotEmpty
                    ? Expanded(
                        child: ListView.builder(
                          controller: _scrollController,
                          itemCount: filteredCompletedEnvelopes.length +
                              (completedListState.isLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < filteredCompletedEnvelopes.length) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: CardListTile(
                                  entity: filteredCompletedEnvelopes[index],
                                  status:
                                      AppLocalizations.of(context)!.completed ??
                                          'Completed',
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
                                status:
                                    AppLocalizations.of(context)!.completed ??
                                        'Completed'))),
              ],
            ),
          ),
        ));
  }
}
