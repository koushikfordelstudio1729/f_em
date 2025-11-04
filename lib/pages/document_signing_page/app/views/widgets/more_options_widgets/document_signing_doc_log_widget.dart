import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/widgets/DocLogWidgetHeader.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/widgets/doc_log_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';

class DocumentLogWidget extends ConsumerWidget {
   const DocumentLogWidget({Key? key}) : super(key: key);
  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentSigningPageProvider.notifier);
    int? documentId = ref.read(documentSigningPageProvider).envelope.documents[0].documentId;
      String? documentIdString = documentId.toString();
      String? year = ref.read(docLogheaderUpdateProvider.notifier).state;
      ref.watch(docLogheaderUpdateProvider);
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Fixed Header
          Padding(
            padding: const EdgeInsets.all(16.0),
           // child: H3Medium(text: AppLocalizations.of(context)?.document_log ?? 'Document log'),
           child: DocLogWidgetHeader( documentIdString: documentIdString,),
          ),
          // Scrollable Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: FutureBuilder(
                
                future: viewModel.getDocLogs(documentIdString,year!),
                builder:
                    (context, AsyncSnapshot<List<DocumentLogEntity>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: BackdropLoader());
                  }

                  if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return  Text(AppLocalizations.of(context)?.no_logs_available ?? 'No logs available');
                  }

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: snapshot.data!.map((log) {
                        final timestamp =
                            '${log.date ?? ''} • ${log.time ?? ''}';
                        final signatureType =
                            log.action?.replaceAll('Signed using ', '') ??
                                'No action';

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: DocumentLogCard(
                            initials: Utils.getInitials(log.userName ?? ''),
                            name: log.userName ?? AppLocalizations.of(context)?.unknown_user ?? 'Unknown User',
                            email: log.userEmail ?? AppLocalizations.of(context)?.no_email ?? 'No email',
                            timestamp: timestamp,
                            signatureType: signatureType,
                            ipAddress: log.ipAddress ?? AppLocalizations.of(context)?.no_ip ?? 'No IP',
                            browserDetails: log.browserDetails ?? 'No browser details',
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
