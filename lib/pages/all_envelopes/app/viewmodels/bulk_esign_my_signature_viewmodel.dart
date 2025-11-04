import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/bulk_esign_mysignature_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/bulk_init_esign_mysignature_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/add_signature/app/provider/add_signature_provider.dart';
import '../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../../../commons/components/user_signature/app/providers/user_signature_provider.dart';
import '../../../../commons/constants/enums.dart';

class BulkEsignMySignatureViewmodel
    extends StateNotifier<BulkEsignMysignatureState> {
  BulkInitEsignMysignatureUsecase _bulkInitEsignMysignatureUsecase;

  BulkEsignMySignatureViewmodel(this._bulkInitEsignMysignatureUsecase)
      : super(BulkEsignMysignatureState());

  
  
  
}
