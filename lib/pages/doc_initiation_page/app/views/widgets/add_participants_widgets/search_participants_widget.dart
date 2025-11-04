import 'dart:async';

import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/add_external_participants_button_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participants_list_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../commons/constants/enums.dart';

class SearchParticipantsWidget extends ConsumerStatefulWidget {
  final bool isGroup;
  final bool showAddExternalParticipantsButton;
  final bool isTempaltePage;
  final int? slotIndex;
  final ParticipantRole? role;

  const SearchParticipantsWidget({
    super.key,
    this.isGroup = false,
    this.isTempaltePage = false,
    this.showAddExternalParticipantsButton = false,
    this.slotIndex,
    this.role,
  });

  @override
  SearchParticipantsWidgetState createState() =>
      SearchParticipantsWidgetState();
}

class SearchParticipantsWidgetState
    extends ConsumerState<SearchParticipantsWidget> {
  String searchQuery = '';
  final FocusNode _focusNode = FocusNode();
  Timer? _debounceTimer;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
    _debounceTimer?.cancel();
  }

  Future _debounceSearch(String value) async {
    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 0), () async {
      if (!mounted) return;

      final templatePageViewmodel = ref.read(templatePageProvider.notifier);
      final docInitViewModel = ref.read(docInitiationPageProvider.notifier);

      if (widget.isTempaltePage) {
        templatePageViewmodel.searchParticipants(value, ref);
      } else {
        docInitViewModel.searchParticipants(widget.role, value, ref);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final docInitViewModel = ref.read(docInitiationPageProvider.notifier);
    final docInitstate = ref.watch(docInitiationPageProvider);

    final templatePageViewmodel = ref.read(templatePageProvider.notifier);
    final templatePageState = ref.watch(templatePageProvider);

    final participants = widget.isTempaltePage
        ? templatePageState.filteredParticipants
        : docInitstate.filteredParticipants ?? [];

    final selectedParticipants = widget.isTempaltePage
        ? templatePageState.selectedParticipants
        : (widget.isGroup
            ? docInitstate.newGroup.participants
            : docInitstate.selectedParticipants ?? []);

    final isLoading = widget.isTempaltePage
        ? templatePageState.isLoading
        : docInitstate.isLoading;

    final filteredParticipants = templatePageState.filteredParticipants.length;
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        widget.isTempaltePage
            ? templatePageViewmodel.clearFilteredParticipants()
            : docInitViewModel.clearFilteredParticipants();
      },
      child: Container(
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.only(right: 16, bottom: 16),
                    child: SvgPicture.asset(
                      AppIcons.leftArrowIcon,
                      width: 24,
                      height: 24,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandNeutral900,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                H3Medium(
                  text: AppLocalizations.of(context)?.search_participant ??
                      'Search participant',
                ),
              ],
            ),
            const SizedBox(height: 16),
            //here participant add works , need to chcek which page is it working for

            AlphaNumericTextfieldWidget(
              focusNode: _focusNode,
              hintText: AppLocalizations.of(context)?.search_by_name_or_email ??
                  'Search by name or email',
              leadingIconPath: AppIcons.searchIcon,
              onTextChanged: (value) async {
                await _debounceSearch(value);
                setState(() {
                  searchQuery = value;
                });
              },
              hasClearTextButton: true,
              inputFormatters: [
                LengthLimitingTextInputFormatter(50),
              ],
            ),

            // Info Text
            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.infoIcon,
                  width: 16,
                  height: 16,
                  colorFilter: const ColorFilter.mode(
                      AppColors.brandNeutral600, BlendMode.srcIn),
                ),
                const SizedBox(width: 4),
                B4Medium(
                  text: AppLocalizations.of(context)
                          ?.enter_minimum_4_characters ??
                      'Enter minimum 4 characters',
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (widget.showAddExternalParticipantsButton)
              AddExternalParticipantsButtonWidget(
                addToGroup: false,
                isTemplate: widget.isTempaltePage,
                filteredParticipants: filteredParticipants,
              ),

            Expanded(
              child: isLoading
                  ? const Center(
                      child: CustomLoader(),
                    )
                  : SingleChildScrollView(
                      child: participants.isNotEmpty
                          ? ParticipantsListWidget(
                              participants: participants,
                              searchQuery: searchQuery,
                              selectedParticipants: selectedParticipants,
                              isGroup: widget.isGroup,
                              isTempaltePage: widget.isTempaltePage,
                              slotIndex: widget.slotIndex,
                            )
                          : null),
            ),

            if (widget.isTempaltePage == false)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: SizedBox(
                  width: double.maxFinite,
                  child: SolidButtonWidget(
                    label: AppLocalizations.of(context)?.next ?? 'Next',
                    onPressed: selectedParticipants.isNotEmpty
                        ? () {
                            widget.isGroup
                                ? docInitViewModel
                                    .addGroupParticipants(selectedParticipants)
                                : docInitViewModel.addParticipants(
                                    widget.role!, selectedParticipants);
                            Navigator.pop(context);
                          }
                        : null, // Disable button if no participants are selected
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
