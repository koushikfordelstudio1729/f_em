import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ESignaturePinForm extends ConsumerStatefulWidget {
  final bool isValidating;

  const ESignaturePinForm({
    super.key,
    required this.isValidating,
  });

  @override
  ConsumerState<ESignaturePinForm> createState() => _ESignaturePinFormState();
}

class _ESignaturePinFormState extends ConsumerState<ESignaturePinForm> {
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
      _isApplyEnabled = widget.isValidating
          ? _textController.text.isNotEmpty
          : _textController.text.isNotEmpty &&
              _textController.text.length >= 4 &&
              _textController.text.length <= 6;
    });
  }

  void _handleReset() {
    _textController.clear(); // Clear the text field
    _updateButtonState(); // Update the Apply button state
  }

  @override
  Widget build(BuildContext context) {
    final previewState = ref.watch(documentPreviewPageProvider);
    final previewViewmodel = ref.read(documentPreviewPageProvider.notifier);

    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H3Medium(
                text:
                    '${widget.isValidating ? 'Authenticate' : 'Set'} ESignature pin',
              ),
              const SizedBox(height: 16),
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
                      'Enter ${widget.isValidating ? '' : 'New'} certificate pin',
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
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]|'))
                ],
                keyboardType: TextInputType.number,
              ),
              if (!widget.isValidating) ...[
                const SizedBox(height: 16),
                B3Medium(text: 'PIN must contain:'),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      AppIcons.infoIcon,
                      height: 16.0,
                      width: 16.0,
                      colorFilter: ColorFilter.mode(
                        _textController.text.length < 4
                            ? AppColors.stateRed500
                            : AppColors.brandNeutral700,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    Flexible(
                      child: B4Medium(
                        text: 'Minimum 4 characters in length.',
                        color: _textController.text.length < 4
                            ? AppColors.stateRed500
                            : AppColors.brandNeutral700,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      AppIcons.infoIcon,
                      height: 16.0,
                      width: 16.0,
                      colorFilter: ColorFilter.mode(
                        _textController.text.length > 6
                            ? AppColors.stateRed500
                            : AppColors.brandNeutral700,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    Flexible(
                      child: B4Medium(
                        text: 'Maximum 6 characters in length.',
                        color: _textController.text.length > 6
                            ? AppColors.stateRed500
                            : AppColors.brandNeutral700,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      AppIcons.infoIcon,
                      height: 16.0,
                      width: 16.0,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandNeutral700,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    Flexible(
                      child: B4Medium(
                        text: 'Allows only numeric values.',
                        color: AppColors.brandNeutral700,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ] else
                const SizedBox(height: 40),
                // Expanded(child: OutlinedButtonWidget(label: 'Reset', onPressed: _handleReset,)),
                // const SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: OutlinedButtonWidget(label: 'ForgotPIN', onPressed:(){
                    
                    previewViewmodel.handleForgotPIN(context, ref);

                  } )),
                  const SizedBox(width: 12,),
                  // Expanded(
                  //   child: OutlinedButtonWidget(
                  //     label: 'Reset',
                  //     onPressed: _handleReset,
                  //   ),
                  // ),
                  // const SizedBox(width: 10),
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'Apply',
                      onPressed: _isApplyEnabled
                          ? () {
                              widget.isValidating
                                  ? previewViewmodel
                                      .handleEsignaturePinValidation(
                                          _textController.text, context, ref)
                                  : previewViewmodel.handleSetEsignaturePin(
                                      _textController.text, context, ref);
                              _textController.clear();
                            }
                          : null,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        if (previewState.isLoading)
          const Positioned.fill(child: BackdropLoader())
      ],
    );
  }
}
