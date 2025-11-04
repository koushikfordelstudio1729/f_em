import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommonBottomWidgetSheet extends ConsumerStatefulWidget {
  final int workFlowId;
  final String title;
  final String confirm_button_str;
  final String hintText_str;
  final String subtitle;
  final int? documentId;
  final String? status;
  final bool isInside;

  const CommonBottomWidgetSheet(
      {super.key,
      required this.workFlowId,
      required this.documentId,
      required this.title,
      required this.confirm_button_str,
      required this.hintText_str,
      required this.status,
      required this.subtitle,
      required this.isInside});

  @override
  ConsumerState<CommonBottomWidgetSheet> createState() =>
      _CommonBottomWidgetSheetState();
}

class _CommonBottomWidgetSheetState
    extends ConsumerState<CommonBottomWidgetSheet> {
  final TextEditingController _controller = TextEditingController();
  bool _isTextEntered = false;
   final _inputFormatter = FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]'));

  @override
  void initState() {
    super.initState();
    if(widget.confirm_button_str == 'Recall'){
        _isTextEntered = true; 
    }
    if(widget.title.contains('inactive'))
    {
      _isTextEntered = true;
    }
    if(widget.title.contains('reminder')){
      _isTextEntered = true;
    }
    _controller.addListener(_updateController);
  }

String? _validateInput(String? value) {
    if (value != null && value.contains(RegExp(r'[^a-z A-Z0-9\s]'))) {
      return AppLocalizations.of(context)!.special_characters_are_not_allowed ?? 'Special characters are not allowed';
    }
    return null;
  }
  void _updateController() {
    setState(() {
      _isTextEntered = _controller.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_updateController);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(otherActionsPageProvider.notifier);
    final state = ref.watch(otherActionsPageProvider);
    if(state.isLoading){
      return const Center(child: BackdropLoader());
    }
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        
      
      padding: EdgeInsetsDirectional.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Bold(text: widget.title),
          const SizedBox(
            height: 2,
          ),
          B3Medium(
            text: widget.subtitle,
            color: AppColors.brandNeutral700,
          ),
          const SizedBox(
            height: 8,
          ), 
          
          
          if (widget.title == AppLocalizations.of(context)!.recall_this_envelope  || widget.title == AppLocalizations.of(context)!.decline_envelope
              )
            Padding(
              padding: const EdgeInsetsDirectional.only(
                top: 16,
              ),
              child: TextField(
                maxLines: 3,
                maxLength: 200,
                controller: _controller,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]')),
                  LengthLimitingTextInputFormatter(200),
                ],
                decoration: InputDecoration(
                  errorText: _validateInput(_controller.text),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  hintText: widget.hintText_str,
                  helperText: AppLocalizations.of(context)!.only_numbers_characters_spaces_are_allowed ?? 'Only letters, numbers and spaces allowed',
                  hintStyle: const TextStyle(color: AppColors.brandNeutral400),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                          color: AppColors.brandPrimary600, width: 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      )),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 10, vertical: 12),
                    child: H4Bold(
                      text: AppLocalizations.of(context)!.cancel ?? 'Cancel',
                      color: AppColors.brandPrimary600,
                    ),
                  ),
                ),
                Padding(padding: EdgeInsetsDirectional.symmetric(horizontal: 10),
                child: SolidButtonWidget(label: widget.confirm_button_str, onPressed: _isTextEntered? (){
                    if(widget.confirm_button_str == AppLocalizations.of(context)!.recall){
                      viewModel.recallEnvelope(context, widget.workFlowId, _controller.text, ref, widget.isInside);
                    }else if(widget.confirm_button_str == AppLocalizations.of(context)!.decline){
                      viewModel.declineEnvelope(context, widget.workFlowId.toString(), _controller.text, ref, widget.isInside);
                    }
                    else if(widget.confirm_button_str == AppLocalizations.of(context)!.mark_as_inactive ){
                      if(widget.status == AppLocalizations.of(context)!.drafts) {
                        viewModel.markAsInactiveDocument(context, widget.documentId!, ref, widget.isInside, widget.status!);
                      } else if(widget.status!= AppLocalizations.of(context)!.drafts){
                        viewModel.markAsInactiveEnvelope(context, widget.workFlowId, widget.status!, widget.documentId!, ref, widget.isInside);
                      }
                    }
                    else if(widget.confirm_button_str == AppLocalizations.of(context)!.send){
                      viewModel.sendReminder(context, widget.workFlowId, ref);
                    }
                }: null,),),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
