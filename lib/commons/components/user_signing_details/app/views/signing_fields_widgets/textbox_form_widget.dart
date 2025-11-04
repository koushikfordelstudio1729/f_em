import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TextboxFormWidget extends ConsumerStatefulWidget {
  final String label;
  final String initialText;
  final String hintText;
  final Function(String) onApplyPressed;
  final bool isTextbox;

  const TextboxFormWidget({
    super.key,
    required this.label,
    required this.hintText,
    this.initialText = '',
    required this.onApplyPressed,
    this.isTextbox = false,
  });

  @override
  ConsumerState<TextboxFormWidget> createState() => _TextboxFormWidgetState();
}

class _TextboxFormWidgetState extends ConsumerState<TextboxFormWidget> {
  late TextEditingController _textController;
  final FocusNode _focusNode = FocusNode();
  bool _isApplyEnabled = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText);
    // Add a listener to the TextController
    _textController.addListener(_updateButtonState);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void didUpdateWidget(covariant TextboxFormWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // if the incoming initialText has changed, update the controller
    if (oldWidget.initialText != widget.initialText) {
      _textController.text = widget.initialText;
      _updateButtonState();
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      _isApplyEnabled = _textController.text.isNotEmpty;
    });
  }

  void _handleReset() {
    _textController.clear(); // Clear the text field
    _updateButtonState(); // Update the Apply button state
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(documentSigningPageProvider);
    ref.watch(documentPreviewPageProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(text: widget.label),
          const SizedBox(height: 16),
          TextFormField(
            controller: _textController,
            focusNode: _focusNode,
            style: TextStyles.b3Medium(),
            maxLines: widget.isTextbox ? 4 : 1,
            enabled: true,
            readOnly: false,
            inputFormatters: [
              LengthLimitingTextInputFormatter(200),
              TextInputFormatter.withFunction((oldValue, newValue) {
                if (newValue.text.startsWith(' ')) {
                  return oldValue;
                }
                return newValue;
              }),
            ],
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.transparent,
              isCollapsed: true,
              contentPadding: const EdgeInsetsDirectional.symmetric(
                vertical: 12.0,
                horizontal: 16.0,
              ),
              hintText: widget.hintText,
              hintStyle: TextStyles.b3Medium(
                color: AppColors.brandNeutral400,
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
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.stateRed400,
                  width: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: 'Reset',
                  onPressed: _handleReset,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SolidButtonWidget(
                  label: 'Apply',
                  onPressed: _isApplyEnabled
                      ? () {
                          widget.onApplyPressed(_textController.text);
                        }
                      : null,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
