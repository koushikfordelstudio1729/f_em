import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/signature_type_bottomsheet_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/views/walkthrough_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/bulk_sign_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/card_list_tile.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelopes_header.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_row_for_first_view_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/walk_through_widgets/bulk_sign_walk_through_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/walk_through_widgets/need_your_signature_document_walk_through.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_images.dart';
import '../../../providers/envelope_count_provider.dart';
import '../walk_through_widgets/long_press_walk_through_widget.dart';
import '../walk_through_widgets/press_walk_thorugh_widget.dart';
import '../walk_through_widgets/three_dots_walk_through_widget.dart';
import 'widgets/empty_screen_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String status = 'Need your signature';

class NeedYourSignatureWidget extends ConsumerStatefulWidget {
  final bool? showCheckboxes;

  const NeedYourSignatureWidget({super.key, this.showCheckboxes});
  @override
  _NeedYourSignatureWidgetState createState() =>
      _NeedYourSignatureWidgetState();
}

class _NeedYourSignatureWidgetState
    extends ConsumerState<NeedYourSignatureWidget> {
  late ScrollController _scrollController;
  bool onTapped = false;
  List<bool> _checkedItems = [];
  bool _isSearchActive = false;
  late TextEditingController _searchController;

  @override
  void initState() {
    final viewModel = ref.read(needYourSignatureListProvider.notifier);
    viewModel.resetPageNumber(1);
    viewModel.updateFilter(
        newDocOwner: "",
        newStartDate: "",
        newCategoryName: "",
        newLastSignedBy: "",
        newEndDate: "",
        newExpiryEndDate: "",
        newExpiryStartDate: "");
    _scrollController = ScrollController();
    _searchController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final needYourSignatureState = ref.read(needYourSignatureListProvider);
      if (needYourSignatureState.entitiesList != null) {
        // setState(() {
        //   _checkedItems = List<bool>.filled(needYourSignatureState.entitiesList!.length, false);
        // });
      }
    });
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        final needYourSignatureState = ref.read(needYourSignatureListProvider);
        if (!needYourSignatureState.isLoading) {
          // Trigger pagination
          ref
              .read(needYourSignatureListProvider.notifier)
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
    final GlobalKey _editButtonKey = GlobalKey();
    final GlobalKey _elementKey = GlobalKey();
    final GlobalKey _longpresselementKey = GlobalKey();
    final GlobalKey _threeDotselementsKey = GlobalKey();
    final needYourSignatureListState = ref.watch(needYourSignatureListProvider);
    final viewmodel = ref.read(needYourSignatureListProvider.notifier);
    bool bulkSignEnabled = ref.watch(isBulkSignEnabled);
    final searchState = ref.watch(searchProvider);

    List<EnvelopeDataEntity>? filteredNeedYourSignatureEnvelopes =
        searchState.searchQuery.isNotEmpty
            ? needYourSignatureListState.entitiesList!
                .where((envelope) => (envelope.displayName ?? "")
                    .toLowerCase()
                    .contains(searchState.searchQuery.toLowerCase()))
                .toList()
            : needYourSignatureListState.entitiesList;

    if (needYourSignatureListState.isLoading &&
        needYourSignatureListState.isEmpty) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
    }
    final hasDocuments = needYourSignatureListState.entitiesList != null &&
        needYourSignatureListState.entitiesList!.isNotEmpty;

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
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Envelopesheader(
                        isBulkSignNeeded: true,
                        editButtonKey: _editButtonKey,
                        header_status: status,
                        entities: needYourSignatureListState.entitiesList!,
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
                    if (needYourSignatureListState.entitiesList!.isNotEmpty)
                      EnvelopeFirstViewWidget(
                          status_str: AppLocalizations.of(context)!.need_your_signature ?? 'Need your signature'),
                    hasDocuments
                        ? Expanded(
                            child: ListView.builder(
                              controller: _scrollController,
                              itemCount:
                                  filteredNeedYourSignatureEnvelopes!.length +
                                      (needYourSignatureListState.isLoading
                                          ? 1
                                          : 0),
                              itemBuilder: (context, index) {
                                if (index <
                                    filteredNeedYourSignatureEnvelopes.length) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: Row(
                                      children: [
                                        // Checkbox inside Row
                                        if (bulkSignEnabled)
                                          Checkbox(
                                            value: needYourSignatureListState
                                                .checkedItem[index],
                                            onChanged: (value) {
                                              viewmodel.updateCheckedItem(
                                                  index, value!);
                                            },
                                          ),

                                        // Wrap CardListTile with Expanded or Flexible if needed
                                        Expanded(
                                          child: CardListTile(
                                            key: index == 0
                                                ? _longpresselementKey
                                                : null,
                                            threeDotselementsKey: index == 0
                                                ? _threeDotselementsKey
                                                : null,
                                            elementKey:
                                                index == 0 ? _elementKey : null,
                                            entity:
                                                filteredNeedYourSignatureEnvelopes[
                                                    index],
                                            status: AppLocalizations.of(context)!.pending_c ?? 'Pending',
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                                return const Center(child: BackdropLoader());
                              },
                            ),
                          )
                        :  Expanded(
                            child: Center(
                                child: EmptyScreenWidget(
                                    status: AppLocalizations.of(context)!.need_your_signature ?? 'Need your signature'))),
                    if (bulkSignEnabled &&
                        needYourSignatureListState.selectedItems > 0)
                      _buildEnvelopeSelected(
                          needYourSignatureListState.selectedItems, ref)
                  ],
                ),
                if (hasDocuments)
                  WalkthroughWidget(
                      highlightedKeys: [
                        _editButtonKey,
                        _longpresselementKey,
                        _longpresselementKey,
                        _threeDotselementsKey,
                      ],
                      highlightedWidgets: [
                        BulkSignWalkThroughWidget(
                          hasWhiteBorder: true,
                          documents:
                              needYourSignatureListState.entitiesList ?? [],
                        ),
                        LongPressWalkThroughWidget(
                          documents:
                              needYourSignatureListState.entitiesList![0],
                          hasWhiteBorder: true,
                          longpresselementKey: _longpresselementKey,
                        ),
                        PressWalkThorughWidget(
                          documents:
                              needYourSignatureListState.entitiesList![0],
                          hasWhiteBorder: true,
                          longpresselementKey: _longpresselementKey,
                        ),
                        ThreeDotsWalkThroughWidget(
                          documents:
                              needYourSignatureListState.entitiesList![0],
                          hasWhiteBorder: true,
                        ),
                      ],
                      customWalkthroughWidgets: [
                        NeedYourSignatureDocumentWalkThrough(
                          title: AppLocalizations.of(context)!.bulk_signing ?? 'Bulk Signing',
                          icon: '',
                          description:
                              AppLocalizations.of(context)!.sign_multiple_documents_at_once_no_need_to_sign_each_one_individually ?? 'sign multiple documents at once, no need to sign each one individually',
                          onNext: () {
                            ref
                                .read(walkthroughViewModelProvider.notifier)
                                .nextStep();
                          },
                          pageKey: 'NeedYourSignaturePage',
                        ),
                        NeedYourSignatureDocumentWalkThrough(
                          title: AppLocalizations.of(context)!.long_press ?? 'Long Press',
                          icon: AppImages.longPressIcon,
                          description:
                              AppLocalizations.of(context)!.you_can_long_press_on_any_envelope_to_see_the_entire_envelope_details ?? 'You can long press on any envelope to see the entire envelope details.',
                          onNext: () {
                            ref
                                .read(walkthroughViewModelProvider.notifier)
                                .nextStep();
                          },
                          pageKey: 'NeedYourSignaturePage',
                          width: 279,
                        ),
                        NeedYourSignatureDocumentWalkThrough(
                          title: AppLocalizations.of(context)!.tap_to_access ?? 'Tap to access',
                          icon: '',
                          description:
                              AppLocalizations.of(context)!.tap_the_envelope_to_open_it_and_view_or_manage_the_document_inside ?? 'Tap the envelope to open it and view or manage the document inside',
                          onNext: () {
                            ref
                                .read(walkthroughViewModelProvider.notifier)
                                .nextStep();
                          },
                          pageKey: 'NeedYourSignaturePage',
                          width: 279,
                        ),
                        NeedYourSignatureDocumentWalkThrough(
                          title: AppLocalizations.of(context)!.envelope_actions ??'Envelope actions',
                          icon: '',
                          description:
                              AppLocalizations.of(context)!.tap_on_3_dot_menu_to_access_all_the_envelope_related_actions??'Tap on 3-dot menu to access all the envelope releated actions',
                          onNext: () {
                            ref
                                .read(walkthroughViewModelProvider.notifier)
                                .completeWalkthrough('NeedYourSignaturePage');
                          },
                          pageKey: 'NeedYourSignaturePage',
                          skipText: 'Got it',
                        ),
                      ],
                      pageKey: 'NeedYourSignaturePage',
                      isAbove: const [true, false, false, false],
                      triangleColor: const Color(0xFFFFF6F1),
                      isMultiStep: true,
                      pointerAlignment: const [
                        PositionAlignment.end,
                        PositionAlignment.defaultPosition,
                        PositionAlignment.defaultPosition,
                        PositionAlignment.end
                      ],
                      positionAlignment: const [
                        PositionAlignment.end,
                        PositionAlignment.defaultPosition,
                        PositionAlignment.defaultPosition,
                        PositionAlignment.end
                      ],
                      customWalkthroughWidgetWidth: 256)
              ],
            ),
          ),
        ));
  }

  Future<void> _showProgressIndicator() async {
    setState(() {
      onTapped = false;
    });
  }

  Widget _buildEnvelopeSelected(int selectedEnvelopes, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 150,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.brandNeutral200),
        borderRadius: const BorderRadius.horizontal(
          right: Radius.circular(20.0),
          left: Radius.circular(20.0),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B1Bold(text: '$selectedEnvelopes ${AppLocalizations.of(context)!.envelopes_selected}'),
          const Spacer(),
          SizedBox(
      height: 48,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              borderColor: AppColors.brandNeutral900,
              labelColor: AppColors.brandNeutral900,
              label: AppLocalizations.of(context)!.cancel ?? 'Cancel',
              onPressed: () {
                ref.read(isBulkSignEnabled.notifier).state = false;
                ref.read(needYourSignatureListProvider.notifier).resetCheckList();
              },
            ),
          ),
          const SizedBox(
            width: 12.0,
          ),
          Expanded(
              child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                   Map<String, dynamic> result = ref
                          .read(needYourSignatureListProvider.notifier)
                          .selectedEnvelopes();
                      List<String> selectedEnvelopeNames =
                          result['selectedEnvelopes'];
                      List<Map<String, dynamic>> workFlowDetails =
                          result['workFlowDetails'];

                      openCustomBottomSheet(
                          context: context,
                          child: SignatureTypeBottomSheet(
                            isBulkSign: true,
                            bulkSignEnvelopes: selectedEnvelopeNames,
                            bulkWorkFlowDetails: workFlowDetails,
                          ));
           
              
              },
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: AppColors.brandPrimary300,
                backgroundColor: AppColors.brandPrimary600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              
              child:  Text(
                '${AppLocalizations.of(context)!.sign} $selectedEnvelopes ${AppLocalizations.of(context)!.envelopes}',
                style: TextStyle(
                  color:  AppColors.brandPrimary50,
                  fontSize: 14,
                  height: 1.5,
                  fontFamily: 'Gilroy-SemiBold',
                ),
              ),
              // child: H4Medium(
              //   text: 'Sign $selectedEnvelopes envelopes',
              //   color: AppColors.brandPrimary50,
              // ),
            ),
          )),
        ],
      ),
    )

        ],
      ),
    );
  }
}
