import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/bulk_action_data_source.dart';

import '../../domain/entities/bulk_eign_my_signature_entity.dart';
import '../../domain/repositories/bulk_init_esign_repository.dart';

class BulkEsignRepositoryImpl extends BulkInitEsignRepository{

  BulkActionDataSource _bulkActionDataSource;
  BulkEsignRepositoryImpl(this._bulkActionDataSource);
  
  @override
  Future<BulkeSignMySignatureResponseEntity> bulkInitiateeSignMySignature(List<Map<String, dynamic>> workflowDetails) async{
    final bulkIniteSignMySignatureresponse = await _bulkActionDataSource.bulkInitiateeSignMySignature(workflowDetails);
    return bulkIniteSignMySignatureresponse.toEntity();
  }

}