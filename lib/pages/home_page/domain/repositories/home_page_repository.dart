import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';

import '../../../all_envelopes/domain/entities/envelope_data_entity.dart';

abstract class HomePageRepository {
  Future<List<EnvelopeDataEntity>> getDrafts(
    int pagesize,
    int currentPage,
    String selectedYear,
  );

  Future<List<SigningControlEntity>> getDraftsDataByDocumentId(int documentId);

  Future<List<NotificationEntity>> getNotifications();

  Future<List<EnvelopeDataEntity>> getEnvelopesToSign(
    int pagesize,
    int currentPage,
    String selectedYear,
  );

  Future<List<EnvelopeDataEntity>> getEnvelopesForApproval(
    int pagesize,
    int currentPage,
    String selectedYear,
  );

  Future<List<EnvelopeDataEntity>> getVoidedEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String voidedDate,
  );

  Future<List<AllEnvelopeDataEntity>> getAllEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String categoryName,
    String startDate,
    String docOwner,
    String endDate,
    String expiryStartDate,
    String ecpiryEndDate,
  );

  Future<List<EnvelopeDataEntity>> getWaitingForOthersEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String lastSignedBy,
    String docOwner,
    String startDate,
    String categoryName,
    String endDate,
    String expiryStartDate,
    String expiryEndDate,
  );

  Future<List<EnvelopeDataEntity>> getNeedYourSignatureEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String lastSignedBy,
    String docOwner,
    String startDate,
    String categoryName,
    String endDate,
    String expiryStartDate,
    String expiryEndDate,
  );

  Future<List<EnvelopeDataEntity>> getCompletedEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String docOwner,
    String startDate,
    String categoryName,
    String endDate,
    String completedStartDate,
    String completedEndDate,
    String expiryStartDate,
    String expiryEndDate,
  );

  Future<List<EnvelopeDataEntity>> getDeclinedEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String declinedDate,
    String declinedBy,
    String catergoryName,
    String declinedEndDate,
    String expiryStartDate,
    String expiryEndDate,
    String endDate,
    String startDate,
    String docOwner
  );

  Future<List<EnvelopeDataEntity>> getReaclledEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String recalledDate,
    String categoryName,
    String startDate,
    String endDate,
    String docOwner,
    String recalledEndDate,
    String expiryStartDate,
    String expiryEndDate,
  );

  Future<List<EnvelopeDataEntity>> getInactiveEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String inactiveDate,
    String categoryName,
    String startDate,
    String endDate,
    String docOwner,
    String expiryStartDate,
    String expiryEndDate,
    String inactiveEndDate,
  );

  Future<List<EnvelopeDataEntity>> getPurgedEnvelopes(
    int pageSize,
    int currentPage,
    String selectedYear,
    String purgedDate,
    String categoryName,
  );
   Future<CommonResponseEntity> bulkSign( 
     String signatureImage,
     List<Map<String, dynamic>> bulkWorkFlowDetails
  );

  Future<CommonResponseEntity> bulkeSign(
    List<Map<String, dynamic>> bulkWorkFlowDetails, 
    ESignParamsDto dto
  );

  Future<String> getImage(int documentId);

 Future<List<KnowMoreEntity>> getYouTubeVideoLinks();
 

}