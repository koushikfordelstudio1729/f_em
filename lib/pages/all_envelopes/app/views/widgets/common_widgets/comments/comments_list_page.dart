import 'dart:ui';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comment_edit_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_delete_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/send_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommentsListPage extends ConsumerWidget {
  final List<CommentsEntity> listOfComments;
  final String subscriberId;
  final List<GlobalKey> containerKeys = [];
  final GlobalKey<SendWidgetState> sendWidgetKey = GlobalKey<SendWidgetState>();
  final GlobalKey commentSectionKey = GlobalKey();
  CommentsListPage(
      {super.key, required this.listOfComments, required this.subscriberId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    _updateContainerKeys(listOfComments.length);

    return _buildCommentsSection(ref, context, commentSectionKey);
  }

  Widget _buildCommentsSection(
      WidgetRef ref, BuildContext context, GlobalKey commentSectionKey) {
    return Column(
      key: commentSectionKey,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H3Medium(
                text: AppLocalizations.of(context)!.comments ?? 'Comments',
                color: AppColors.brandNeutral900,
              ),
              const SizedBox(height: 20),
              Expanded(
                  child: Container(child: _buildCommentsList(context, ref))),
              const SizedBox(height: 10),
              SendWidget(
                key: sendWidgetKey,
                isEditCommentController: false,
                editCommentFocusNode: FocusNode(),
                onSend: (comment, commentid) {
                  ref
                      .read(commentsPageProvider.notifier)
                      .addComment(comment, context, ref);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommentsList(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(
          listOfComments.length,
          (index) => GestureDetector(
            child: Container(
              key: containerKeys[index],
              padding: index == listOfComments.length - 1
                  ? const EdgeInsets.only(bottom: 290)
                  : null,
              child: CommentsPage(
                isFromEditCommentPage: false,
                index: index,
                onButtonPressed: (String action) async {
                  if (action == AppLocalizations.of(context)!.reply) {
                    scrollToItem(index);
                    sendWidgetKey.currentState?.updateReplyText(
                        listOfComments[index].userName ?? '', false);
                  } else if (action == AppLocalizations.of(context)!.edit) {
                    await scrollToItem(index);
                    final RenderBox blueBoxRenderBox = containerKeys[index]
                        .currentContext!
                        .findRenderObject() as RenderBox;
                    final Offset blueBoxPosition =
                        blueBoxRenderBox.localToGlobal(Offset.zero);
                    sendWidgetKey.currentState?.updateReplyText('', true);
                    _showBottomSheet(
                        ref,
                        context,
                        index,
                        listOfComments[index].commentId ?? '',
                        listOfComments[index].comment ?? '',
                        subscriberId,
                        blueBoxRenderBox,
                        blueBoxPosition);
                  } else if (action == AppLocalizations.of(context)!.delete) {
                    sendWidgetKey.currentState?.updateReplyText('', false);
                    String commentId = listOfComments[index].commentId ?? '';
                    openCustomBottomSheet(
                        context: context,
                        child: CommentsDeletePage(
                          commentId: commentId,
                        ));
                  }
                },
                subscriberId: subscriberId,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _updateContainerKeys(int length) {
    if (containerKeys.length != length) {
      containerKeys
        ..clear()
        ..addAll(
          List.generate(
            length,
            (index) => GlobalKey(),
          ),
        );
    }
  }

  Future<void> scrollToItem(int index) async {
    final context = containerKeys[index].currentContext!;
    await Scrollable.ensureVisible(context,
        duration: const Duration(milliseconds: 300));
  }

  void _showBottomSheet(
    WidgetRef ref,
    BuildContext context,
    int index,
    String _commentId,
    String comment,
    String subscriberId,
    RenderBox blueBoxRenderBox,
    Offset blueBoxPosition,
  ) {
    FocusNode editFocus = FocusNode();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Stack(
          children: [
            // Blurred background
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: Container(color: const Color(0xff1c1c1e).withOpacity(0.6)),
            ),

            Positioned(
                top: blueBoxPosition.dy,
                left: blueBoxPosition.dx,
                child: Container(
                  height: blueBoxRenderBox.size.height + 16,
                  width: blueBoxRenderBox.size.width,
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: CommentEditPage(
                    index: index,
                    commentId: _commentId,
                    comment: comment,
                    subscriberId: subscriberId,
                  ),
                )),
            Positioned(
              bottom: 0, // Align the input field at the top
              left: 0,
              right: 0,

              child: Container(

                  // height: sendWidget.size.height,
                  // width: sendWidget.size.width,
                  child: SendWidget(
                      editableComment: comment,
                      editCommentFocusNode: editFocus,
                      onSend: (comment, commentId) {
                        ref
                            .read(commentsPageProvider.notifier)
                            .updateComments(_commentId, comment, context, ref);
                      },
                      isEditCommentController: true)),
            )
          ],
        );
      },
    );
  }
}
