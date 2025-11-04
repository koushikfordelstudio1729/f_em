import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class CommentsTextFieldWidget extends StatefulWidget {
  final String? initialText;
  final String? hintText;
  final ValueChanged<String>? onTextChanged;
  final int maxLength;
  final int maxLines;
  final int minLines;
  final String? label;

  const CommentsTextFieldWidget({
    super.key,
    this.initialText,
    this.hintText,
    this.onTextChanged,
    this.maxLength = 200,
    this.maxLines = 5,
    this.minLines = 3,
    this.label,
  });

  @override
  State<CommentsTextFieldWidget> createState() =>
      _CommentsTextFieldWidgetState();
}

class _CommentsTextFieldWidgetState extends State<CommentsTextFieldWidget> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  int _currentLength = 0;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText ?? '');
    _focusNode = FocusNode();
    _currentLength = _controller.text.length;

    _controller.addListener(() {
      setState(() {
        _currentLength = _controller.text.length;
      });
      widget.onTextChanged?.call(_controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(CommentsTextFieldWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialText != oldWidget.initialText) {
      _controller.text = widget.initialText ?? '';
      _currentLength = _controller.text.length;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          B3Medium(
            text: widget.label!,
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: _focusNode.hasFocus
                  ? AppColors.brandPrimary600
                  : AppColors.brandNeutral300,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            maxLength: widget.maxLength,
            maxLines: widget.maxLines,
            minLines: widget.minLines,
            textInputAction: TextInputAction.newline,
            inputFormatters: [
              LengthLimitingTextInputFormatter(widget.maxLength),
            ],
            style: const TextStyle(
              fontSize: 16.0,
              color: AppColors.brandNeutral900,
              fontWeight: FontWeight.w400,
            ),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: const TextStyle(
                fontSize: 16.0,
                color: AppColors.brandNeutral400,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: const EdgeInsets.all(16.0),
              border: InputBorder.none,
              counterText: '', // Hide the default counter
            ),
            onChanged: (value) {
              widget.onTextChanged?.call(value);
            },
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: B3Medium(
            text: 'Maximum ${widget.maxLength} characters allowed',
            color: AppColors.brandNeutral600,
          ),
        ),
      ],
    );
  }
}
