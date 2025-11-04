import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../../../../../commons/constants/app_colors.dart';
import '../../../../../commons/theming/text_styles.dart';
import '../../providers/document_preview_page_provider.dart';

class ShowEnterOTPWidget extends ConsumerStatefulWidget {
  bool isValidating;

  ShowEnterOTPWidget({super.key, required this.isValidating});

  _ShowEnterOTPWidgetState createState() => _ShowEnterOTPWidgetState();
}

class _ShowEnterOTPWidgetState extends ConsumerState<ShowEnterOTPWidget> {
  late TextEditingController _textController;
  final FocusNode _focusNode = FocusNode();
  bool _isApplyEnabled = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: '');
    _textController.addListener(_updateButtonState);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      _isApplyEnabled = !widget.isValidating
          ? _textController.text.isNotEmpty
          : _textController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final previewViewmodel = ref.read(documentPreviewPageProvider.notifier);

    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                  child: B1Bold(
                text: 'OTP Verification',
                color: AppColors.brandNeutral900,
              )),
              const SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: _textController,
                focusNode: _focusNode,
                style: TextStyles.b3Medium(),
                maxLines: 1,
                enabled: true,
                readOnly: false,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.transparent,
                  isCollapsed: true,
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                    vertical: 12.0,
                    horizontal: 16.0,
                  ),
                  hintText:
                      'Enter OTP',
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
                onTapOutside: (_) {
                  FocusScope.of(context).unfocus();
                },
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))
                ],
                
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 25.0),
              SolidButtonWidget(
                label: 'Submit',
                onPressed: _isApplyEnabled
                    ? () {
                        previewViewmodel.validateOTPForeSignaturePIN(
                            context, _textController.text, ref);
                      }
                    : null,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
