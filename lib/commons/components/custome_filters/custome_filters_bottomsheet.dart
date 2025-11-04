import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/text_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/filter_config_class.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/date_picker_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomeFiltersBottomsheet extends StatefulWidget {
  final FilterConfig config;
  final Map<String, dynamic>? appliedFilters;

  const CustomeFiltersBottomsheet({
    super.key,
    required this.config,
    this.appliedFilters,
  });

  @override
  State<CustomeFiltersBottomsheet> createState() =>
      _CustomeFiltersBottomsheetState();
}

class _CustomeFiltersBottomsheetState extends State<CustomeFiltersBottomsheet> {
  late String selectedFilterSection;
  late List<FilterSection> sections;
  Map<String, dynamic> dateFilters = {};

  @override
  void initState() {
    super.initState();
    selectedFilterSection = widget.config.initialActiveSection ??
        (widget.config.sections.isNotEmpty
            ? widget.config.sections.first.id
            : '');
    sections = List.from(widget.config.sections);

    if (widget.appliedFilters != null &&
        widget.appliedFilters!['date'] != null) {
      dateFilters = Map<String, dynamic>.from(
          widget.appliedFilters!['date'] as Map<String, dynamic>);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasAnyFilters = _hasAnyActiveFilters();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: H3Medium(text: "Filters"),
        ),
        const SizedBox(height: 12),
        Container(
          height: 450,
          color: Colors.white,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 125,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.brandNeutral200,
                    ),
                    const SizedBox(height: 12),
                    ...sections.map((section) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _buildFilterTab(section.id, section.title),
                        )),
                  ],
                ),
              ),
              // Right panel
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      left: BorderSide(
                          color: AppColors.brandNeutral200, width: 1),
                      top: BorderSide(
                          color: AppColors.brandNeutral200, width: 1),
                    ),
                  ),
                  child: _buildRightPanel(),
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: AppColors.brandPrimary600.withOpacity(0.1),
                spreadRadius: 0,
                blurRadius: 4,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            top: 12,
            bottom: 8,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextButtonWidget(
                  label: "Clear All",
                  onPressed: hasAnyFilters ? _clearAllFilters : null,
                  labelColor: hasAnyFilters
                      ? AppColors.brandPrimary600
                      : AppColors.brandPrimary600.withOpacity(0.5),
                  isEnabled: hasAnyFilters,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SolidButtonWidget(
                  label: "Apply",
                  onPressed: hasAnyFilters ? _applyFilters : null,
                  isEnabled: hasAnyFilters,
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildFilterTab(String sectionId, String title) {
    final isSelected = selectedFilterSection == sectionId;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilterSection = sectionId;
        });
      },
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8, left: 10),
              child: B3Medium(text: title),
            ),
          ),
          if (isSelected)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 4,
                height: 25,
                decoration: const BoxDecoration(
                  color: AppColors.brandSecondary500,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRightPanel() {
    final currentSection = sections.firstWhere(
      (section) => section.id == selectedFilterSection,
      orElse: () => sections.first,
    );

    switch (currentSection.type) {
      case FilterType.date:
        return _buildDateFilter(currentSection);
      case FilterType.checkbox:
        return _buildCheckboxFilter(currentSection);
      case FilterType.radio:
        return _buildRadioFilter(currentSection);
      case FilterType.custom:
        return _buildCustomFilter(currentSection);
      default:
        return _buildCheckboxFilter(currentSection);
    }
  }

  Widget _buildDateFilter(FilterSection section) {
    final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: section.title),
        const SizedBox(height: 8),
        DatePickerTextField(
          hintText: "Select date",
          initialText: dateFilters['singleDate'],
          onTextChanged: (text) {
            setState(() {
              dateFilters['singleDate'] = text;
            });
          },
          enabled: !isDateRangeEnabled,
        ),
        const SizedBox(height: 16),
        CustomCheckbox(
          onTap: () {
            setState(() {
              dateFilters['isDateRangeEnabled'] = !isDateRangeEnabled;
            });
          },
          isChecked: isDateRangeEnabled,
          text: "Search by date range",
        ),
        if (isDateRangeEnabled) ...[
          const SizedBox(height: 16),
          B3Medium(text: "From"),
          const SizedBox(height: 8),
          DatePickerTextField(
            hintText: "Select date",
            initialText: dateFilters['fromDate'],
            onTextChanged: (text) {
              setState(() {
                dateFilters['fromDate'] = text;
              });
            },
            enabled: isDateRangeEnabled,
          ),
          const SizedBox(height: 16),
          B3Medium(text: "To"),
          const SizedBox(height: 8),
          DatePickerTextField(
            hintText: "Select date",
            initialText: dateFilters['toDate'],
            onTextChanged: (text) {
              setState(() {
                dateFilters['toDate'] = text;
              });
            },
            enabled: isDateRangeEnabled,
          ),
        ],
      ],
    );
  }

  Widget _buildCheckboxFilter(FilterSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: section.title),
        const SizedBox(height: 16),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: section.options.map((option) {
                final index = section.options.indexOf(option);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CustomCheckbox(
                    onTap: () {
                      setState(() {
                        final sectionIndex =
                            sections.indexWhere((s) => s.id == section.id);
                        final updatedOptions =
                            List<FilterOption>.from(section.options);
                        updatedOptions[index] =
                            option.copyWith(isSelected: !option.isSelected);
                        sections[sectionIndex] =
                            section.copyWith(options: updatedOptions);
                      });
                    },
                    isChecked: option.isSelected,
                    text: option.label,
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRadioFilter(FilterSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: section.title),
        const SizedBox(height: 16),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: section.options.map((option) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    title: Text(option.label),
                    leading: Radio<String>(
                      value: option.id,
                      groupValue: section.options
                          .firstWhere(
                            (opt) => opt.isSelected,
                            orElse: () => FilterOption(id: '', label: ''),
                          )
                          .id,
                      onChanged: (String? value) {
                        if (value != null) {
                          setState(() {
                            final sectionIndex =
                                sections.indexWhere((s) => s.id == section.id);
                            final updatedOptions = section.options
                                .map((opt) =>
                                    opt.copyWith(isSelected: opt.id == value))
                                .toList();
                            sections[sectionIndex] =
                                section.copyWith(options: updatedOptions);
                          });
                        }
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomFilter(FilterSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: section.title),
        const SizedBox(height: 16),
        const Text("Custom filter implementation goes here"),
      ],
    );
  }

  void _clearAllFilters() {
    setState(() {
      sections = sections.map((section) {
        final clearedOptions = section.options
            .map((option) => option.copyWith(isSelected: false))
            .toList();
        return section.copyWith(options: clearedOptions);
      }).toList();
      dateFilters.clear();
    });

    if (widget.config.onClear != null) {
      widget.config.onClear!();
    }
    Navigator.pop(context);
  }

  void _applyFilters() {
    if (widget.config.onApply != null) {
      final allFilters = <String, dynamic>{};

      if (dateFilters.isNotEmpty) {
        allFilters['date'] = dateFilters;
      }

      for (final section in sections) {
        final selectedOptions =
            section.options.where((opt) => opt.isSelected).toList();
        if (selectedOptions.isNotEmpty) {
          allFilters[section.id] =
              selectedOptions.map((opt) => opt.id).toList();
        }
      }

      widget.config.onApply!(allFilters);
    }

    Navigator.pop(context);
  }

  bool _hasAnyActiveFilters() {
    bool hasDateFilters = false;
    if (dateFilters.isNotEmpty) {
      final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

      if (isDateRangeEnabled) {
        final fromDate = dateFilters['fromDate'] as String?;
        final toDate = dateFilters['toDate'] as String?;
        hasDateFilters = (fromDate != null && fromDate.isNotEmpty) ||
            (toDate != null && toDate.isNotEmpty);
      } else {
        final singleDate = dateFilters['singleDate'] as String?;
        hasDateFilters = singleDate != null && singleDate.isNotEmpty;
      }
    }

    bool hasOtherFilters = sections
        .any((section) => section.options.any((option) => option.isSelected));

    return hasDateFilters || hasOtherFilters;
  }
}
