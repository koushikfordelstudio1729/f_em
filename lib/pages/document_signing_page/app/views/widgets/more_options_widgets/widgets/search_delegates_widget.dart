import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/users_for_delegate_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchDelegatesWidget extends ConsumerStatefulWidget {
  final Function(String name, String email) onDelegateSelected;

  const SearchDelegatesWidget({
    super.key,
    required this.onDelegateSelected,
  });

  @override
  SearchDelegatesWidgetState createState() => SearchDelegatesWidgetState();
}

class SearchDelegatesWidgetState extends ConsumerState<SearchDelegatesWidget> {
  final searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(documentSigningPageProvider.notifier);
    final state = ref.watch(documentSigningPageProvider);

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  color: Colors.transparent,
                  padding: const EdgeInsets.only(right: 16),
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
                text: 'Search Delegate',
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Search Field
          EmailAutocompleteWidget(
            hintText: 'Search by name or email',
            initialValue: '',
            suggestions: state.filteredUsersForDelegate,
          ),
          // Suggestions List
          const SizedBox(height: 16),
          Expanded(
            child: state.filteredUsersForDelegate.isEmpty
                ? Center(
                    child: B3Medium(
                      text: 'No results found',
                      color: AppColors.brandNeutral600,
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: state.filteredUsersForDelegate.length,
                    separatorBuilder: (context, index) => const Padding(
                      padding: EdgeInsetsDirectional.only(start: 60),
                      child: Divider(
                        height: 1,
                        color: AppColors.brandNeutral200,
                      ),
                    ),
                    itemBuilder: (context, index) {
                      final user = state.filteredUsersForDelegate[index];
                      return InkWell(
                        onTap: () {
                          widget.onDelegateSelected(
                            user.fullName,
                            user.emailId,
                          );
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              // User Icon
                              CircleAvatar(
                                backgroundColor: AppColors.accentIndigo200,
                                child: B2Bold(
                                  text: Utils.getInitials(user.fullName),
                                  color: AppColors.accentIndigo800,
                                ),
                              ),
                              const SizedBox(width: 12),
                              // User Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    B3Bold(text: user.fullName),
                                    const SizedBox(height: 4),
                                    B4Medium(
                                      text: user.emailId,
                                      color: AppColors.brandNeutral700,
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}

class EmailAutocompleteWidget extends ConsumerStatefulWidget {
  final String initialValue;
  final List<UsersForDelegateModel> suggestions;
  final String? hintText;

  const EmailAutocompleteWidget({
    super.key,
    required this.initialValue,
    required this.suggestions,
    this.hintText,
  });

  @override
  ConsumerState<EmailAutocompleteWidget> createState() =>
      _EmailAutocompleteWidgetState();
}

class _EmailAutocompleteWidgetState
    extends ConsumerState<EmailAutocompleteWidget> {
  final TextEditingController _controller = TextEditingController();
  List<UsersForDelegateModel> filteredUsers = [];
  final LayerLink _layerLink = LayerLink();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.initialValue;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: SizedBox(
        width: double.infinity,
        child: TextField(
          style: TextStyles.b3Medium(),
          controller: _controller,
          enabled: true,
          readOnly: false,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.transparent,
            isCollapsed: true,
            contentPadding: const EdgeInsetsDirectional.only(
              top: 12.0,
              bottom: 12.0,
              start: 16.0,
              end: 16.0,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 16.0,
                end: 8.0,
              ),
              child: SvgPicture.asset(
                AppIcons.searchIcon,
                width: 18,
                height: 18,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral600,
                  BlendMode.srcIn,
                ),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 42,
              minHeight: 42,
            ),
            hintText: widget.hintText ?? 'e.g. name@example.com',
            hintStyle: TextStyles.b3Medium(
              color: AppColors.brandNeutral400,
            ),
            suffixIconConstraints: const BoxConstraints(
              maxHeight: 18.0,
              maxWidth: 60.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandPrimary600,
                width: 1.0,
              ),
            ),
            // errorText: null,
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.stateRed400,
                width: 1.0,
              ),
            ),
          ),
          onChanged: (value) {
            ref
                .read(documentSigningPageProvider.notifier)
                .filterUsersForDelegateByEmail(value);
          },
          onTapOutside: (_) {
            FocusScope.of(context).unfocus();
          },
        ),
      ),
    );
  }
}
