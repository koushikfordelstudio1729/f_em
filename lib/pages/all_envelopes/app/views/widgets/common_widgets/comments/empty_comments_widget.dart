import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/send_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmptyCommentsWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      height: MediaQuery.of(context).size.height * 0.39 + keyboardHeight,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Stack(
     //   crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 25,
            child: H3Medium(
              text: AppLocalizations.of(context)!.comments ?? 'Comments',
              color: AppColors.brandNeutral900,
            ),
          ),
          const SizedBox(height: 32),
          Container(
            height: 168,
            child: Center(
              child: Column(
                children: [
                  SvgPicture.asset(
                    AppIcons.noComments,
                    width: 107,
                    height: 124,
                  ),
                  const SizedBox(height: 16),
                  H2Medium(
                    text: AppLocalizations.of(context)!.no_comments_posted_yet ?? 'No comments posted yet',
                    color: AppColors.brandNeutral900,
                  ),
                ],
              ),
            ),
          ),
            Positioned(
              bottom: 0, // Align the input field at the top
              left: 0,
              right: 0,
              child: SendWidget(
                isEditCommentController: false,
                editCommentFocusNode: null,
                onSend: (comment, commentid) {
                  ref.read(commentsPageProvider.notifier).addComment(comment, context,ref);
                },
              )),
        ],
      ),
    );
  }

  
  

}