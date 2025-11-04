import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OtherReasonBottomsheet extends StatefulWidget {
  final void Function(String)? onReasonSubmitted;

  const OtherReasonBottomsheet({
    super.key,
    this.onReasonSubmitted,
  });

  @override
  State<OtherReasonBottomsheet> createState() => _OtherReasonBottomsheetState();
}

class _OtherReasonBottomsheetState extends State<OtherReasonBottomsheet> {
  final TextEditingController _reasonController = TextEditingController();
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _reasonController.addListener(_validateInput);
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _validateInput() {
    setState(() {
      _isValid = _reasonController.text.trim().isNotEmpty;
    });
  }

  void _submitReason() {
    if (_isValid) {
      widget.onReasonSubmitted!(_reasonController.text.trim());
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  color: Colors.transparent,
                  padding: const EdgeInsets.only(right: 16),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      AppColors.brandNeutral900,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              H3Medium(
                  text:
                      ' ${AppLocalizations.of(context)?.other_reason ?? 'Other reason'}'),
            ],
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _reasonController,
            maxLines: 5,
            style: TextStyles.b3Medium(),
            decoration: InputDecoration(
              hintText: '',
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
            ),
            inputFormatters: [
              LengthLimitingTextInputFormatter(200),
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
          ),
          const SizedBox(height: 38),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            width: double.maxFinite,
            child: SolidButtonWidget(
              label: ' ${AppLocalizations.of(context)?.save ?? 'Save'}',
              onPressed: _isValid ? _submitReason : null,
            ),
          ),
        ],
      ),
    );
  }
}
