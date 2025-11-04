import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/home_page/data/datasources/home_page_remote_datasource.dart';
import 'package:em_signer_flutter/pages/home_page/data/models/youtube_video_list_model.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';

class HomePageRepositoryImpl extends HomePageRepository {
  final HomePageRemoteDatasource _remoteDatasource;

  HomePageRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<EnvelopeDataEntity>> getEnvelopesToSign(
    int pagesize,
    int currentPage,
    String selectedYear,
  ) async {
    final envelopes = await _remoteDatasource.getEnvelopes(
      'pending',
      pagesize,
      currentPage,
      selectedYear,
    );
    return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
  }

  @override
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
      String expiryEndDate) async {
    final envelopes = await _remoteDatasource.getEnvelopes(
        'completed', pageSize, currentPage, selectedYear,
        docOwner: docOwner,
        startDate: startDate,
        categoryName: categoryName,
        endDate: endDate,
        completedStartDate: completedStartDate,
        completedEndDate: completedEndDate,
        expiryStartDate: expiryStartDate,
        expiryEndDate: expiryEndDate);
    return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
  }

  @override
  Future<List<EnvelopeDataEntity>> getDrafts(
      int pagesize, int currentPage, String selectedYear) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'drafts', pagesize, currentPage, selectedYear);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching drafts: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<List<EnvelopeDataEntity>> getDeclinedEnvelopes(
      int pageSize,
      int pageNumber,
      String selectedYear,
      String declinedDate,
      String declinedBy,
      String catergoryName,
      String declinedEndDate,
      String expiryStartDate,
      String expiryEndDate,
      String endDate,
      String startDate,
      String docOwner) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'declined', pageSize, pageNumber, selectedYear,
          declinedDate: declinedDate,
          declinedBy: declinedBy,
          categoryName: catergoryName,
          declinedEndDate: declinedEndDate,
          expiryStartDate: expiryStartDate,
          expiryEndDate: expiryEndDate,
          endDate: endDate,
          startDate: startDate,
          docOwner: docOwner);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching drafts: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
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
      String expiryEndDate) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'recalled', pageSize, currentPage, selectedYear,
          recalledDate: recalledDate,
          categoryName: categoryName,
          recalledEndDate: recalledEndDate,
          startDate: startDate,
          endDate: endDate,
          docOwner: docOwner,
          expiryStartDate: expiryStartDate,
          expiryEndDate: expiryEndDate);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching drafts: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<List<AllEnvelopeDataEntity>> getAllEnvelopes(
      int pageSize,
      int currentPage,
      String selectedYear,
      String categoryName,
      String startDate,
      String docOwner,
      String endDate,
      String expiryStartDate,
      String ecpiryEndDate) async {
    try {
      final envelopes = await _remoteDatasource.getAllEnvelopes(
          pageSize,
          currentPage,
          selectedYear,
          categoryName,
          startDate,
          docOwner,
          endDate,
          expiryStartDate,
          ecpiryEndDate);
      print("Total response " + envelopes.toString());
      List<AllEnvelopeDataEntity> result =
          envelopes.map((e) => e.toEntity()).toList();
      return result;
    } catch (e) {
      print('Error while fetching all envelopes: $e');
      return [];
    }
  }

  @override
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
      String expiryEndDate) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'cosign', pageSize, currentPage, selectedYear,
          lastSignedBy: lastSignedBy,
          docOwner: docOwner,
          startDate: startDate,
          categoryName: categoryName,
          endDate: endDate,
          expiryStartDate: expiryStartDate,
          expiryEndDate: expiryEndDate);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print('Error while fetching waiting for others envelopes: $e');
      return [];
    }
  }

  @override
  Future<List<EnvelopeDataEntity>> getVoidedEnvelopes(int pageSize,
      int pageNumber, String selectedYear, String voidedDate) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'voided', pageSize, pageNumber, selectedYear,
          voidedDate: voidedDate);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching drafts: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<List<EnvelopeDataEntity>> getPurgedEnvelopes(
      int pageSize,
      int pageNumber,
      String selectedYear,
      String purgedDate,
      String categoryName) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'purged', pageSize, pageNumber, selectedYear,
          purgedDate: purgedDate, categoryName: categoryName);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching drafts: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<List<EnvelopeDataEntity>> getInactiveEnvelopes(
      int pageSize,
      int pageNumber,
      String selectedYear,
      String inactiveDate,
      String categoryName,
      String startDate,
      String endDate,
      String docOwner,
      String expiryStartDate,
      String expiryEndDate,
      String inactiveEndDate) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
          'Inactive', pageSize, pageNumber, selectedYear,
          inactiveDate: inactiveDate, categoryName: categoryName);
      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching drafts: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    // TODO: implement getNotifications
    print('calling get notifications');
    return [];
  }

  @override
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
      String expiryEndDate) async {
    try {
      final envelopes = await _remoteDatasource.getEnvelopes(
        'pending',
        pageSize,
        currentPage,
        selectedYear,
        lastSignedBy: lastSignedBy,
        docOwner: docOwner,
        startDate: startDate,
        categoryName: categoryName,
        endDate: endDate,
        expiryStartDate: expiryStartDate,
        expiryEndDate: expiryEndDate,
      );

      return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
    } catch (e) {
      print("Error fetching need your signatures: $e");
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<List<EnvelopeDataEntity>> getEnvelopesForApproval(
      int pagesize, int currentPage, String selectedYear) async {
    final envelopes = await _remoteDatasource.getEnvelopes(
      'cosign',
      pagesize,
      currentPage,
      selectedYear,
    );
    return envelopes.map((e) => e.toEnvelopeDataEntity()).toList();
  }

  @override
  Future<List<SigningControlEntity>> getDraftsDataByDocumentId(
      int documentId) async {
    final models =
        await _remoteDatasource.getDraftsDataByDocumentId(documentId);
    return models.map((e) => e.toControlEntity()).toList();
  }

  @override
  Future<CommonResponseEntity> bulkSign(String signatureImage,
      List<Map<String, dynamic>> bulkWorkFlowDetails) async {
    final result = await _remoteDatasource.bulkSignDoc(
        signatureImage, bulkWorkFlowDetails);
    return result.toEntity();
  }

  Future<CommonResponseEntity> bulkeSign(
      List<Map<String, dynamic>> bulkWorkFlowDetails,
      ESignParamsDto dto) async {
    final result =
        await _remoteDatasource.bulkeSignDoc(bulkWorkFlowDetails, dto);
    return result.toEntity();
  }

  @override
  Future<String> getImage(int documentId) {
    return _remoteDatasource.getImage(documentId);
  }

  @override
  Future<List<KnowMoreEntity>> getYouTubeVideoLinks() async {
    final result = await _remoteDatasource.getYouTubeVideoLinks();
    return result.map((e) => e.toEntity()).toList();
  }
}
