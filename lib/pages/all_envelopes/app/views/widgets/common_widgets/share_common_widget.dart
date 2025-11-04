import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';

class ShareBottomWidgetSheet extends ConsumerStatefulWidget {
  final int workFlowId;

  const ShareBottomWidgetSheet({
    Key? key,
    required this.workFlowId,
  }) : super(key: key);

  @override
  ConsumerState<ShareBottomWidgetSheet> createState() =>
      _ShareBottomWidgetSheetState();
}

class _ShareBottomWidgetSheetState
    extends ConsumerState<ShareBottomWidgetSheet> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _recentCheckedValue = false;
  bool _isEmailValid = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_onEmailChanged);
  }

  void _onEmailChanged() {
    setState(() {
      _isEmailValid = EmailValidator.isValid(_emailController.text);
    });
  }

  @override
  void dispose() {
    _emailController
      ..removeListener(_onEmailChanged)
      ..dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(shareEnvelopeUsecaseProvider.notifier);
    final state = ref.watch(shareEnvelopeUsecaseProvider);

    if (state.isLoading) {
      return const Center(child: BackdropLoader());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(
            text: AppLocalizations.of(context)?.share ?? 'Share',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 20),
          B3Medium(
            text: AppLocalizations.of(context)?.email_id ?? 'Email ID',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 5),
          EmailTextFieldWidget(
            initialText: '',
            onTextChanged: (email) {
              _emailController.text = email;
            },
            onBlurred: (_) {
              setState(() {
                _isEmailValid = EmailValidator.isValid(_emailController.text);
              });
            },
          ),
          const SizedBox(height: 10),
          B3Medium(
            text: AppLocalizations.of(context)?.message_optional ??
                'Message (optional)',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 8),
          TextField(
            maxLines: 6,
            minLines: 6,
            controller: _messageController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: AppColors.brandNeutral400,
                  width: 1,
                ),
              ),
            ),
            inputFormatters: [
              LengthLimitingTextInputFormatter(200),
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.topRight,
            child: B3Medium(
              text: AppLocalizations.of(context)
                      ?.maximum_200_characters_allowed ??
                  'Maximum 200 characters are allowed',
              color: AppColors.brandNeutral600,
              textAlign: TextAlign.right,
            ),
          ),
          Row(
            children: [
              Checkbox(
                value: _recentCheckedValue,
                onChanged: (bool? value) {
                  setState(() {
                    _recentCheckedValue = value ?? false;
                  });
                },
              ),
              B3Medium(
                text: AppLocalizations.of(context)?.share_attachments ??
                    'Share Attachments',
                color: AppColors.brandNeutral900,
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: AppLocalizations.of(context)?.share ?? 'Share',
              onPressed: _isEmailValid
                  ? () async {
                      await viewModel.shareEnvelope(
                        context,
                        widget.workFlowId,
                        _emailController.text.trim(),
                        _messageController.text.trim(),
                        _recentCheckedValue,
                      );
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
