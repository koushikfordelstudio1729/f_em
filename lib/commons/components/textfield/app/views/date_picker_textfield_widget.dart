import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatePickerTextField extends StatefulWidget {
  final String hintText;
  final String? initialText;
  final Function(String) onTextChanged;
  final bool hasClearTextButton;
  final bool enabled;
  final String dateFormat;

  const DatePickerTextField({
    super.key,
    required this.hintText,
    this.initialText,
    required this.onTextChanged,
    this.hasClearTextButton = true,
    this.enabled = true,
    this.dateFormat = 'dd-MM-yyyy',
  });

  @override
  State<DatePickerTextField> createState() => _DatePickerTextFieldState();
}

class _DatePickerTextFieldState extends State<DatePickerTextField> {
  late TextEditingController _controller;
  late DateFormat _formatter;

  @override
  void initState() {
    super.initState();
    _formatter = DateFormat(widget.dateFormat);
    _controller = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void didUpdateWidget(covariant DatePickerTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    _formatter = DateFormat(widget.dateFormat); // Update formatter if changed

    if (widget.initialText != oldWidget.initialText &&
        widget.initialText != _controller.text) {
      _controller.text = widget.initialText ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime selectedDate = _tryParseDate(_controller.text) ?? DateTime.now();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CalendarDatePicker(
                initialDate: selectedDate,
                firstDate: DateTime(1900),
                lastDate: DateTime(2100),
                onDateChanged: (DateTime newDate) {
                  selectedDate = newDate;
                },
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    child: const Text("Cancel"),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    child: const Text("Ok"),
                    onPressed: () {
                      final formattedDate = _formatter.format(selectedDate);
                      _controller.text = formattedDate;
                      widget.onTextChanged(formattedDate);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  DateTime? _tryParseDate(String dateText) {
    try {
      return _formatter.parse(dateText);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: TextField(
        controller: _controller,
        enabled: widget.enabled,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: const TextStyle(fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today, size: 20),
            onPressed: widget.enabled ? () => _selectDate(context) : null,
            padding: const EdgeInsets.all(8),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                BorderSide(color: Theme.of(context).primaryColor, width: 1.5),
          ),
        ),
        readOnly: true,
        onTap: widget.enabled ? () => _selectDate(context) : null,
      ),
    );
  }
}
