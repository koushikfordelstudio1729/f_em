import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HsmPinForm extends ConsumerStatefulWidget {
  final bool isValidating;
  final HsmCertificateEntity hsmCertificate;

  const HsmPinForm({
    super.key,
    required this.isValidating,
    required this.hsmCertificate,
  });

  @override
  ConsumerState<HsmPinForm> createState() => _HsmPinFormState();
}

class _HsmPinFormState extends ConsumerState<HsmPinForm> {
  late TextEditingController _textController;
  final FocusNode _focusNode = FocusNode();
  bool _isApplyEnabled = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: '');
    // Add a listener to the TextController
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
      _isApplyEnabled = _textController.text.isNotEmpty;
    });
  }

  void _handleReset() {
    _textController.clear(); // Clear the text field
    _updateButtonState(); // Update the Apply button state
  }

  @override
  Widget build(BuildContext context) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);

    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H3Medium(
                text:
                    '${widget.isValidating ? 'Validate' : 'Set'} certificate pin',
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
                              widget.isValidating
                                  ? signatureViewModel
                                      .handleCertificatePinValidation(
                                      context,
                                      widget.hsmCertificate,
                                      _textController.text,
                                    )
                                  : signatureViewModel.handleSetCertificatePin(
                                      context,
                                      widget.hsmCertificate,
                                      _textController.text,
                                    );
                            }
                          : null,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        if (signatureState.isLoading)
          const Positioned.fill(child: BackdropLoader())
      ],
    );
  }
}
