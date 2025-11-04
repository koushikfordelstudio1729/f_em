import 'package:em_signer_flutter/commons/components/custome_filters/custome_filters_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/filter_config_class.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomeFilters extends StatelessWidget {
  final FilterConfig filterConfig;
  final int activeFilterCount;
  final Map<String, dynamic>? appliedFilters;

  const CustomeFilters({
    super.key,
    required this.filterConfig,
    this.activeFilterCount = 0,
    this.appliedFilters,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4.5, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.brandSecondary100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: GestureDetector(
              onTap: () {
                openCustomBottomSheet(
                  context: context,
                  child: CustomeFiltersBottomsheet(
                    config: filterConfig,
                    appliedFilters: appliedFilters,
                  ),
                );
              },
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppIcons.filtersIcon,
                    width: 18,
                    height: 18,
                  ),
                  if (activeFilterCount > 0) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        activeFilterCount.toString(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          ...filterConfig.sections
              .map((section) => _buildFilterChip(context, section)),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, FilterSection section) {
    bool hasActiveFilters = false;

    if (section.type == FilterType.date) {
      final dateFilters = appliedFilters?['date'] as Map<String, dynamic>?;
      if (dateFilters != null) {
        final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

        if (isDateRangeEnabled) {
          final fromDate = dateFilters['fromDate'] as String?;
          final toDate = dateFilters['toDate'] as String?;
          hasActiveFilters = (fromDate != null && fromDate.isNotEmpty) ||
              (toDate != null && toDate.isNotEmpty);
        } else {
          final singleDate = dateFilters['singleDate'] as String?;
          hasActiveFilters = singleDate != null && singleDate.isNotEmpty;
        }
      }
    } else {
      hasActiveFilters = section.options.any((option) => option.isSelected);
    }

    String displayText = _getDisplayText(section);

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          openCustomBottomSheet(
            context: context,
            child: CustomeFiltersBottomsheet(
              config: filterConfig.copyWith(initialActiveSection: section.id),
              appliedFilters: appliedFilters,
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.red,
            ),
            borderRadius: BorderRadius.circular(20),
            color: hasActiveFilters
                ? Colors.red.withOpacity(0.1)
                : Colors.transparent,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              B4Medium(
                text: displayText,
                color: AppColors.brandNeutral600,
              ),
              const SizedBox(width: 4),
              SvgPicture.asset(
                AppIcons.downArrowIcon,
                width: 16,
                height: 16,
                colorFilter: const ColorFilter.mode(
                  Colors.red,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getDisplayText(FilterSection section) {
    if (section.type == FilterType.date && appliedFilters != null) {
      final dateFilters = appliedFilters!['date'] as Map<String, dynamic>?;

      if (dateFilters != null) {
        final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

        if (isDateRangeEnabled) {
          final fromDate = dateFilters['fromDate'] as String?;
          final toDate = dateFilters['toDate'] as String?;

          if (fromDate != null && toDate != null) {
            return '$fromDate - $toDate';
          } else if (fromDate != null) {
            return 'From: $fromDate';
          } else if (toDate != null) {
            return 'To: $toDate';
          }
        } else {
          final singleDate = dateFilters['singleDate'] as String?;
          if (singleDate != null && singleDate.isNotEmpty) {
            return singleDate;
          }
        }
      }
    }

    if ((section.type == FilterType.checkbox ||
            section.type == FilterType.radio) &&
        appliedFilters != null) {
      final sectionFilters = appliedFilters![section.id] as List<String>?;

      if (sectionFilters != null && sectionFilters.isNotEmpty) {
        if (sectionFilters.length == 1) {
          final selectedOption = section.options.firstWhere(
            (option) => option.id == sectionFilters.first,
            orElse: () => FilterOption(id: '', label: ''),
          );
          if (selectedOption.label.isNotEmpty) {
            return selectedOption.label;
          }
        } else {
          return '${section.title} (${sectionFilters.length})';
        }
      }
    }

    return section.title;
  }
}

extension FilterConfigExtension on FilterConfig {
  FilterConfig copyWith({
    List<FilterSection>? sections,
    Function(Map<String, dynamic> filters)? onApply,
    Function()? onClear,
    String? initialActiveSection,
  }) {
    return FilterConfig(
      sections: sections ?? this.sections,
      onApply: onApply ?? this.onApply,
      onClear: onClear ?? this.onClear,
      initialActiveSection: initialActiveSection ?? this.initialActiveSection,
    );
  }
}
