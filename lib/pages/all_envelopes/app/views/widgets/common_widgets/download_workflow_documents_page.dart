import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/download_workflow_documents_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/download_workflow_documents_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DownloadWorkflowDocumentsPage extends ConsumerWidget
{
  final int workFlowId;
  const DownloadWorkflowDocumentsPage({super.key,required this.workFlowId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    ref.listen<DownloadWorkflowDocumentsState>(downloadWorkflowDocumentsProvider, (previous, next) {
  if ((next.isResponeRecieved ?? false) && (previous?.isResponeRecieved != true)) {
        ref.read(downloadWorkflowDocumentsProvider.notifier).updateListner();
      ref.read(downloadWorkflowDocumentsProvider.notifier).callDownload(context, next.base64Data??'');
      
    }
  });

    final state = ref.watch(downloadWorkflowDocumentsProvider);
 

    return  Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
     
      child: Wrap(
        children: [
            state.isLoading?const Center(child: BackdropLoader(),): _buildEnvelopeDownloadWidget(ref,context) 
        ],
      )
      
      
    );
  }
  Widget _buildEnvelopeDownloadWidget(WidgetRef ref,BuildContext context)
  { 
   

    final state = ref.watch(downloadWorkflowDocumentsProvider);
     final viewmodel = ref.watch(downloadWorkflowDocumentsProvider.notifier);
    String filePath = state.filePath??'';
 
    return Column(
      children:[
        Container(
        child: Column(
          children: [
            Center(child:SvgPicture.asset(AppIcons.envelopeIntiated) ,),
            const SizedBox(height: 25,),
            H2Medium(text: AppLocalizations.of(context)!.envelope_downloaded ?? 'Envelope downloaded',color: AppColors.brandNeutral900,),
            const SizedBox(height: 4,),
          Container(
              child:    B3Regular(text: '${AppLocalizations.of(context)!.file_has_been_successfully_downloaded_at} ${filePath}', color: AppColors.brandNeutral600,softWrap: true,
                overflow: TextOverflow.visible,) ,
            )
        
          ],
        ),
        ),
        const SizedBox( height: 40,),
        Row(
          //mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
            child: OutlinedButtonWidget(
              borderColor: AppColors.brandNeutral900,
              labelColor: AppColors.brandNeutral900,
              label: AppLocalizations.of(context)?.cancel ?? 'Cancel',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(
            width: 12.0,
          ),
          Expanded(child: SolidButtonWidget(label: AppLocalizations.of(context)?.open ??'Open'
        , onPressed: (){
         viewmodel.openFile(state.filePath??'');
         Navigator.pop(context);
              
          })          
          )

          ],
        )
      ]
    );
  }

  
  
  
  

}