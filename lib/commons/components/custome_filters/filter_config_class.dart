class FilterOption {
  final String id;
  final String label;
  final bool isSelected;

  FilterOption({
    required this.id,
    required this.label,
    this.isSelected = false,
  });

  FilterOption copyWith({
    String? id,
    String? label,
    bool? isSelected,
  }) {
    return FilterOption(
      id: id ?? this.id,
      label: label ?? this.label,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class FilterSection {
  final String id;
  final String title;
  final FilterType type;
  final List<FilterOption> options;
  final Map<String, dynamic> additionalData;

  FilterSection({
    required this.id,
    required this.title,
    required this.type,
    this.options = const [],
    this.additionalData = const {},
  });

  FilterSection copyWith({
    String? id,
    String? title,
    FilterType? type,
    List<FilterOption>? options,
    Map<String, dynamic>? additionalData,
  }) {
    return FilterSection(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      options: options ?? this.options,
      additionalData: additionalData ?? this.additionalData,
    );
  }
}

enum FilterType {
  date,
  checkbox,
  radio,
  custom,
}

class FilterConfig {
  final List<FilterSection> sections;
  final Function(Map<String, dynamic> filters)? onApply;
  final Function()? onClear;
  final String? initialActiveSection;

  FilterConfig({
    required this.sections,
    this.onApply,
    this.onClear,
    this.initialActiveSection,
  });
}
