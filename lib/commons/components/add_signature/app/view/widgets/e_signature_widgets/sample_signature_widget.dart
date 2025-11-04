import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class SampleSignatureWidget extends ConsumerStatefulWidget {
  final TextEditingController nameController;
  final String selectedSignature;
  final ValueChanged<String> onSignatureSelected;
  final bool isInitials;

  const SampleSignatureWidget({
    super.key,
    required this.nameController,
    required this.selectedSignature,
    required this.onSignatureSelected,
    this.isInitials = false,
  });

  @override
  ConsumerState<SampleSignatureWidget> createState() =>
      _SampleSignatureWidgetState();
}

class _SampleSignatureWidgetState extends ConsumerState<SampleSignatureWidget> {
  @override
  void initState() {
    super.initState();
    widget.nameController.addListener(_updateTypedContent);
    // Delay the initialization to avoid build-time state modifications
    Future.microtask(() {
      if (!mounted) return;

      // Initialize with user's name from auth provider
      final user = ref.read(authProvider).user;
      if (user != null &&
          user.name != null &&
          widget.nameController.text.isEmpty) {
        widget.nameController.text = user.name!;

        if (widget.isInitials) {
          widget.nameController.text = Utils.getInitials(user.name!);
        }
        _updateTypedContent();
      } else if (widget.nameController.text.isNotEmpty) {
        // Initialize with default font if name exists
        _updateTypedContent();
      }
    });
  }

  @override
  void dispose() {
    widget.nameController.removeListener(_updateTypedContent);
    super.dispose();
  }

  void _updateTypedContent() {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    if (widget.isInitials) {
      signatureViewModel.updateTypedInitials(widget.nameController.text);
    } else {
      signatureViewModel.updateTypedSignature(widget.nameController.text);
    }
  }

  void _handleStyleSelection(int index, String fontFamily) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final name = widget.nameController.text;

    signatureViewModel.selectSignatureStyle(
      index,
      name,
      (selectedName) {
        widget.onSignatureSelected(fontFamily);
      },
      isInitials: widget.isInitials,
    );
  }

  String _getDefaultHintText() {
    return widget.isInitials ? 'Enter initials' : 'Enter name';
  }

  String _getDefaultLabelText() {
    return widget.isInitials ? 'Signer Initials' : 'Signer Name';
  }

  String _getStyleLabel(int index) {
    return widget.isInitials
        ? 'Initials ${index + 1}'
        : 'Signature ${index + 1}';
  }

  @override
  Widget build(BuildContext context) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);
    final fontFamilies = signatureViewModel.fontFamilies;
    final maxLength = widget.isInitials ? 5 : 30;


    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 12),
        B3Medium(
          text: _getDefaultLabelText(),
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.nameController,
          style: TextStyles.b3Medium(),
          inputFormatters: [
            LengthLimitingTextInputFormatter(maxLength),
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
            FilteringTextInputFormatter.deny(RegExp(r'^\s')),
            // This prevents typing a space as the first character
            TextInputFormatter.withFunction((oldValue, newValue) {
              // If the field was empty and new value starts with space, reject it
              if (oldValue.text.isEmpty && newValue.text.startsWith(' ')) {
                return oldValue;
              }
              // If we're editing in the middle and adding text that would create a leading space, reject it
              if (newValue.text.startsWith(' ')) {
                return oldValue;
              }
              // Otherwise accept the new value
              return newValue;
            }),
          ],
          onChanged: (text) {
            // if (widget.isInitials) {
            //   text = Utils.getInitials(text);
            // }
            if (text.isNotEmpty && text.trim().isNotEmpty) {
              widget.nameController.text = text;
              _updateTypedContent();
            }
          },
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
            hintText: _getDefaultHintText(),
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
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          child: Row(
            children: [
              const Icon(
                Icons.info_outline,
                size: 16,
                color: AppColors.brandNeutral600,
              ),
              const SizedBox(width: 4),
              Text(
                'Maximum $maxLength characters',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.brandNeutral600,
                ),
              ),
            ],
          ),
        ),
        ...List.generate(fontFamilies.length, (index) {
          final fontFamily = fontFamilies[index];
          final isSelected = widget.selectedSignature == fontFamily;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 32,
                alignment: Alignment.centerLeft,
                child: B3Medium(
                  text: _getStyleLabel(index),
                  color: AppColors.brandNeutral900,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _handleStyleSelection(index, fontFamily),
                child: Container(
                  height: 62,
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.brandPrimary600
                          : AppColors.brandNeutral400,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 20,
                        width: 20,
                        alignment: Alignment.center,
                        child: Radio(
                          value: fontFamily,
                          groupValue: widget.selectedSignature,
                          activeColor: AppColors.brandPrimary600,
                          onChanged: (_) =>
                              _handleStyleSelection(index, fontFamily),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          height: 32,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            signatureViewModel.getDisplayName(
                                widget.nameController.text,
                                isInitials: widget.isInitials),
                            style: GoogleFonts.getFont(
                              fontFamily,
                              fontSize: widget.isInitials ? 20 : 24,
                              color: AppColors.brandNeutral900,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }
}
