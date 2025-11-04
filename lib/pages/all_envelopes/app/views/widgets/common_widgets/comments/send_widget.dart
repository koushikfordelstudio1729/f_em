import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../../../commons/components/textfield/app/views/alpha_numeric_with_comma_stop_dash_widget.dart';

class SendWidget extends ConsumerStatefulWidget {
  FocusNode? editCommentFocusNode;
  final Function(String comment,String commentId) onSend;
  final bool isEditCommentController;
  final String editableComment;
  SendWidget({
    super.key,
     this.editableComment='',
    this.editCommentFocusNode,
    required this.onSend,
    required this.isEditCommentController,
  });
  

   @override
   ConsumerState<SendWidget> createState() => SendWidgetState();
}

class SendWidgetState extends ConsumerState<SendWidget> {
  bool isDirty = false;
  String comment = '';
  String commentId ='';
 
  String replyName = '';
  late FocusNode _textFieldFocusNode;


  
  @override
  void initState() {
    super.initState();
    // Create a new FocusNode specifically for the text field
    _textFieldFocusNode = FocusNode();
    // Use a post-frame callback to ensure the UI has updated

    if (widget.isEditCommentController) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        handleButtonClick1();
      });
    
    }
  }
   void handleButtonClick() {
  
    if (_textFieldFocusNode.hasFocus) {
      //_textFieldFocusNode.unfocus();
    } else {
      _textFieldFocusNode.requestFocus();
    }
    
  }
   void handleButtonClick1() {
    
      if (widget.isEditCommentController) {
        _textFieldFocusNode.unfocus();
        
      if (widget.editCommentFocusNode!.hasFocus) {
        widget.editCommentFocusNode!.unfocus();
      } else {
        widget.editCommentFocusNode!.requestFocus();
      }
    } 
  }

  void updateReplyText(String newReplyName,bool isEdit) {
    setState(() {
      if(isEdit){
      replyName ='';
      }
      else{
      replyName ='@$newReplyName';
      
      }
    });

    // Use a post-frame callback to ensure the UI has updated
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bool isfocused = _textFieldFocusNode.hasFocus;
      bool iskeyboard = MediaQuery.of(context).viewInsets.bottom ==0;
      
     if(!isEdit){
      if(isfocused&&iskeyboard)
       {
          _textFieldFocusNode.unfocus();
          Future.delayed(const Duration(milliseconds: 100),_textFieldFocusNode.requestFocus);

       }
       else{
       _textFieldFocusNode.requestFocus();}
       
       }
       else
       {
          _textFieldFocusNode.unfocus();
       }
    });
  }
@override
  void didUpdateWidget(covariant SendWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
   
      bool isfocused = _textFieldFocusNode.hasFocus;
      bool iskeyboard = MediaQuery.of(context).viewInsets.bottom ==0;
       if(isfocused&&iskeyboard)
       {
          replyName ='';

       }
  
  }
  @override
  void dispose() {
    _textFieldFocusNode.dispose();
    if (widget.editCommentFocusNode == null) {
    widget.editCommentFocusNode!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
  

    return Padding(
      padding:  EdgeInsets.only(bottom: keyboardHeight),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                height: 57,
                child: 
                
              
                AlphaNumericTextfieldwithspacecommaanddashWidget(
                  key: ValueKey(replyName), // Force rebuild on replyName change
                  initialText:widget.isEditCommentController?widget.editableComment:  replyName,
                  focusNode:widget.isEditCommentController?widget.editCommentFocusNode: _textFieldFocusNode, // Use the dedicated focus node
                  hintText: AppLocalizations.of(context)!.type_in_the_comments ?? 'Type in the comments',
                  onTextChanged: (value) {
                    setState(() {
                        isDirty = value.isNotEmpty;
                       comment = value;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(width: 5),
            if (isDirty) _buildSendButton(),
          ],
        ),
      ),
    );
  }
 Widget _buildSendButton() {
    return GestureDetector(
      onTap: () {
        widget.onSend(comment,commentId);
      

        setState(() {
          comment = '';
          isDirty = false;
        
        });
       
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.brandPrimary100,
        ),
        child:Center(child: SvgPicture.asset(
          AppIcons.sendIcon,
          color: AppColors.brandPrimary700,
          height: 20,
          width: 20,
        )),
      ),
    );
  }


  
}