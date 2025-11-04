// lib/pages/template_page/app/views/widgets/template_header_widget.dart

import 'dart:async';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TemplateHeaderWidget extends ConsumerStatefulWidget {
  final String title;

  const TemplateHeaderWidget({
    super.key,
    required this.title,
  });

  @override
  ConsumerState<TemplateHeaderWidget> createState() =>
      _TemplateHeaderWidgetState();
}

class _TemplateHeaderWidgetState extends ConsumerState<TemplateHeaderWidget> {
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;

  Timer? _debounceTimer;

  void _debounceSearch() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        ref.read(templatePageProvider.notifier).updateSearchQuery(
              _searchController.text,
            );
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
    final templatePageState = ref.watch(templatePageProvider);
    final templatePageViewModel = ref.read(templatePageProvider.notifier);

    _searchController.text = templatePageState.searchQuery;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: _searchController.text.length),
    );

    return Container(
      color: AppColors.brandPrimary100,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: templatePageState.searchOpened
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          GestureDetector(
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, bottom: 22),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
            onTap: () {
              if (templatePageState.searchOpened) {
                templatePageViewModel.resetSearch();
              } else {
                Navigator.pop(context);
              }
            },
          ),
          if (templatePageState.searchOpened)
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(bottom: 22),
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
                    hintText: 'Search by \'template name\'',
                    hintStyle: TextStyles.b3Medium(
                      color: AppColors.brandNeutral400,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsetsDirectional.only(
                          start: 16.0, end: 8.0),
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
                        templatePageViewModel.updateSearchQuery("");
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
                  // onChanged: (text) {
                  //   searchPageViewmodel.updateSearchQuery(text);
                  // },
                  onTapOutside: (_) {
                    _searchFocusNode.unfocus();
                  },
                ),
              ),
            )
          else ...[
            Expanded(
              child: H3Medium(
                text: widget.title,
                color: AppColors.brandNeutral900,
              ),
            ),
            GestureDetector(
              child: SvgPicture.asset(AppIcons.searchIcon, height: 20),
              onTap: () {
                templatePageViewModel.updateSearchOpened(true);
              },
            ),
          ],
          const SizedBox(width: 6.0)
        ],
      ),
    );
  }
}
