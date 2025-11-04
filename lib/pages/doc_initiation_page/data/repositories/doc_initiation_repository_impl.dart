import 'package:em_signer_flutter/pages/doc_initiation_page/data/datasources/doc_initiation_datasource.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/repositories/doc_initiation_repository.dart';

class DocInitiationRepositoryImpl implements DocInitiationRepository {
  final DocInitiationDatasource _docInitiationDatasource;
  final String? currentUserName;

  DocInitiationRepositoryImpl(this._docInitiationDatasource,
      {required this.currentUserName});
  @override
  Future<List<ParticipantEntity>> getAllSignersForSign() async {
    try {
      final response = await _docInitiationDatasource.getAllSignersForSign();
      return response.map((signerModel) {
        // if (signerModel.fullName.toUpperCase() == 'ME' &&
        //     currentUserName != null) {
        //   // Create a new SignerModel with updated name
        //   return SignerModel(
        //     subscriberId: signerModel.subscriberId,
        //     fullName: currentUserName!, // Use current user's name
        //     emailId: signerModel.emailId,
        //     isActive: signerModel.isActive,
        //     userType: signerModel.userType,
        //   ).toParticipantEntity();
        // }
        return signerModel.toParticipantEntity();
      }).toList();
    } catch (e) {
      throw Exception('Error fetching signers');
    }
  }

  @override
  Future<bool> addExternalParticipant(ParticipantEntity participant) async {
    return await _docInitiationDatasource.addExternalParticipant(participant);
  }
}
