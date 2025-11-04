import '../entities/bulk_eign_my_signature_entity.dart';

abstract class BulkInitEsignRepository {
  Future<BulkeSignMySignatureResponseEntity> bulkInitiateeSignMySignature(List<Map<String, dynamic>> workflowDetails);
}