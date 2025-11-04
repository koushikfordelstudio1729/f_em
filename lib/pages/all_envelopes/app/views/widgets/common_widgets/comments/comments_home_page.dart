
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_list_page.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/empty_comments_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';

class CommentsHomePage extends ConsumerStatefulWidget {
  const CommentsHomePage({super.key});

  @override
  ConsumerState<CommentsHomePage> createState() => CommentsHomePageState();
}

class CommentsHomePageState extends ConsumerState<CommentsHomePage> {
  
  @override
  void initState() {
    super.initState();

  }

  @override
  void dispose() {
    // Dispose of the FocusNode to free resources
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(commentsPageProvider);
    return state.isLoading
        ? const Center(child: BackdropLoader())
        : state.listOfComments.isNotEmpty
            ? CommentsListPage(listOfComments: state.listOfComments, subscriberId: state.subscriberId??'') //_buildCommentsSection(ref)
            :EmptyCommentsWidget();
  }

  
  
}
