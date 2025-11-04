import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/widgets/empty_screen_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../providers/envelope_count_provider.dart';
import '../common_widgets/card_list_tile.dart';
import '../common_widgets/envelopes_header.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VoidedEnvelopesWidget extends ConsumerStatefulWidget {
  const VoidedEnvelopesWidget({super.key});
  _VoidedEnvelopesWidgetState createState() => _VoidedEnvelopesWidgetState();
}

class _VoidedEnvelopesWidgetState extends ConsumerState<VoidedEnvelopesWidget> {
  GlobalKey _editButtonKey = GlobalKey();
  bool _isSearchActive = false;
  late TextEditingController _searchController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
    final viewModel = ref.read(completedListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",);

    // Add listener to trigger pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final voidedListState = ref.read(voidedListProvider);
        if (!voidedListState.isLoading) {
          // Trigger pagination
          ref
              .read(voidedListProvider.notifier)
              .getVoidedlist(ref.read(mainheaderUpdateProvider)!);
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
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final getVoidedDocumentsListState = ref.watch(voidedListProvider);
    final searchState = ref.watch(searchProvider);

    List<EnvelopeDataEntity> filteredVoidedEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? getVoidedDocumentsListState.entitiesList
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : getVoidedDocumentsListState.entitiesList;

    if (getVoidedDocumentsListState.isLoading &&
        getVoidedDocumentsListState.entitiesList.isEmpty) {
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
                      header_status: AppLocalizations.of(context)!.voided,
                      editButtonKey: _editButtonKey,
                      entities: [],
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
                  getVoidedDocumentsListState.entitiesList.isNotEmpty
                      ? Expanded(
                          child: ListView.builder(
                            controller: _scrollController,
                            itemCount: filteredVoidedEnvelopes.length +
                                (getVoidedDocumentsListState.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index < filteredVoidedEnvelopes.length) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: CardListTile(
                                      entity: filteredVoidedEnvelopes[index],
                                      status:
                                          AppLocalizations.of(context)!.voided),
                                );
                              }
                            },
                          ),
                        )
                      : const Expanded(
                          child: Center(
                              child: EmptyScreenWidget(status: 'Voided'))),
                ],
              )),
        ));
  }
}
