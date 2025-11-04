import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DropdownCheckboxContent<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final List<T> selectedValues; // Accept a list instead of a single value
  final ValueChanged<List<T>> onItemSelected;
  final String Function(T) getDisplayText;

  const DropdownCheckboxContent({
    Key? key,
    required this.title,
    required this.items,
    required this.selectedValues, // Update here
    required this.onItemSelected,
    required this.getDisplayText,
  }) : super(key: key);

  @override
  State<DropdownCheckboxContent<T>> createState() =>
      _DropdownCheckboxContentState<T>();
}

class _DropdownCheckboxContentState<T>
    extends State<DropdownCheckboxContent<T>> {
  late List<T> _selectedItems;

  @override
  void initState() {
    super.initState();
    _selectedItems = List.from(widget.selectedValues);

    final nonSelectAllItems =
        widget.items.where((item) => item != 'Select all');
    if (nonSelectAllItems.every((item) => _selectedItems.contains(item))) {
      _selectedItems.add(widget.items.first);
    }
  }

  void _onItemSelected(T item, bool? value) {
    setState(() {
      if (item == 'Select all') {
        if (value ?? false) {
          _selectedItems = [...widget.items];
        } else {
          _selectedItems.clear();
        }
      } else {
        if (value ?? false) {
          _selectedItems.add(item);
          if (_selectedItems.length == widget.items.length - 1) {
            _selectedItems.add(widget.items.first);
          }
        } else {
          _selectedItems.remove(item);
          _selectedItems.remove('Select all');
        }
      }
    });

    final resultList =
        _selectedItems.where((item) => item != 'Select all').toList();
    widget.onItemSelected(List.unmodifiable(resultList));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              widget.title,
              style: TextStyles.h3Medium(color: AppColors.brandNeutral900),
            ),
          ),
          Column(
            children: widget.items.map((item) {
              final isSelected = _selectedItems.contains(item);
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 14.0),
                child: InkWell(
                  onTap: () => _onItemSelected(item, !isSelected),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        isSelected
                            ? AppIcons.checkboxCheckedIcon
                            : AppIcons.checkboxUncheckedIcon,
                        width: 20,
                        height: 20,
                        colorFilter: ColorFilter.mode(
                          isSelected
                              ? AppColors.brandPrimary600
                              : AppColors.brandNeutral900,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        widget.getDisplayText(item),
                        style: TextStyles.h4Medium(
                          color: isSelected
                              ? AppColors.brandPrimary600
                              : AppColors.brandNeutral900,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
