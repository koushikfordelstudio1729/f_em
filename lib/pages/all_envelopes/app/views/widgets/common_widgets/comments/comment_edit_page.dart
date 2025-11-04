
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CommentEditPage extends ConsumerStatefulWidget{
  final int index;
  final String commentId;
  final String comment;
  final String subscriberId;
 

  const CommentEditPage({Key? key, required this.index,required this.commentId,required this.comment,required this.subscriberId} ): super(key: key);

  @override
  _CommentEditPageState createState() => _CommentEditPageState();
}

class _CommentEditPageState extends ConsumerState<CommentEditPage> {
  final FocusNode _focusNode = FocusNode();
  

  @override
  void initState() {
    super.initState();
    
   // Automatically request focus when the widget is displayed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
   
  }

  @override
  void dispose() {
    _focusNode.dispose();
 
    
    super.dispose();
  }
  @override
  void didUpdateWidget(covariant CommentEditPage oldWidget) {
   
    super.didUpdateWidget(oldWidget);
 
     double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
     if(keyboardHeight ==0) {
       Navigator.pop(context);
     }
  }

  @override
  Widget build(BuildContext context) {
   
   
    return  Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CommentsPage(
            index: widget.index,
            onButtonPressed: (String action) {
              // Handle button actions here if needed
            },
            subscriberId: widget.subscriberId,
            isFromEditCommentPage: true,
          ),
        ],
      
    );
  }
}