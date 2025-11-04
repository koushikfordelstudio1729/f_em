import 'dart:async';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/search/app/providers/search_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchHeader extends ConsumerStatefulWidget {
  const SearchHeader({super.key});

  @override
  ConsumerState<SearchHeader> createState() => _SearchHeaderState();
}

class _SearchHeaderState extends ConsumerState<SearchHeader> {
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;

  Timer? _debounceTimer;

  void _debounceSearch() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        ref
            .read(searchPageProvider.notifier)
            .updateSearchQuery(_searchController.text, ref);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchController.addListener(_debounceSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchPageState = ref.watch(searchPageProvider);
    final searchPageViewmodel = ref.watch(searchPageProvider.notifier);

    _searchController.text = searchPageState.searchQuery;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: _searchController.text.length),
    );

    return Container(
      color: AppColors.brandPrimary100,
      padding: const EdgeInsetsDirectional.symmetric(
          vertical: 10.0, horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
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
                height: 20,
                width: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral900,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: TextFormField(
                autofocus: true,
                controller: _searchController,
                focusNode: _searchFocusNode,
                style: TextStyles.b3Medium(),
                obscureText: false,
                enabled: true,
                readOnly: false,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.white,
                  isCollapsed: true,
                  contentPadding:
                      const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
                  hintText: 'Search envelopes (min 3 chars)',
                  hintStyle: TextStyles.b3Medium(
                    color: AppColors.brandNeutral400,
                  ),
                  prefixIcon: Padding(
                    padding:
                        const EdgeInsetsDirectional.only(start: 16.0, end: 8.0),
                    child: SvgPicture.asset(
                      AppIcons.searchIcon,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandNeutral400,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  prefixIconConstraints: const BoxConstraints(
                    maxHeight: 16.0,
                    maxWidth: 40.0,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      _searchController.clear();
                      searchPageViewmodel.updateSearchQuery('', ref);
                    },
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(
                          start: 8.0, end: 16.0),
                      child: SvgPicture.asset(
                        AppIcons.closeIcon,
                        colorFilter: const ColorFilter.mode(
                          AppColors.brandNeutral400,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  suffixIconConstraints: const BoxConstraints(
                    maxHeight: 18.0,
                    maxWidth: 42.0,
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
                onTapOutside: (_) {
                  _searchFocusNode.unfocus();
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
