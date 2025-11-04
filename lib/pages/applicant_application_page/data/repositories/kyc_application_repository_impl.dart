import 'package:em_signer_flutter/pages/applicant_application_page/data/datasources/kyc_application_datasource.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/repositories/kyc_application_repository.dart';
import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';

class KycApplicationRepositoryImpl extends KycApplicationRepository {
  final KycApplicationDatasource datasoruce;

  KycApplicationRepositoryImpl(this.datasoruce);

  static bool _flag = true;

  @override
  Future<KycApplicationEntity> verifyESign() async {
    // @Todo: Remove this toggle logic in api integration
    final currentFlag = !_flag;
    _flag = !_flag; // Toggle for next call

    await Future.delayed(Duration(seconds: 1));

    return KycApplicationEntity(
      applicationId: '3557016008',
      product: 'Class 3 - General 2 years',
      type: 'Organisation',
      orgName: 'Wireless Communication',
      orgUnit: 'Testing',
      progressValue: 8 / 9,
      isPasswordSet: currentFlag,
      sections: [
        KycSectionEntity(
          id: "1",
          title: 'KYC Enrolment & payment',
          completed: 6,
          total: 6,
          isExpanded: false,
          isCancelled: true,
          steps: [
            StepItemEntity(
              title: 'Enrolment information',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
            StepItemEntity(
              title: 'Mobile verification',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
            StepItemEntity(
              title: 'Email verification',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
            StepItemEntity(
              title: 'Video recording',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
            StepItemEntity(
              title: 'Photograph',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
            StepItemEntity(
              title: 'Credential setup',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
          ],
        ),
        KycSectionEntity(
          id: "2",
          title: 'Approval & download',
          completed: 1,
          total: 3,
          isExpanded: false,
          showButton: true,
          steps: [
            StepItemEntity(
              title: 'eMudhra: approval of application',
              isCompleted: true,
              timestamp: '29 Jan, 2025 (03:41 PM)',
            ),
            StepItemEntity(
              title: 'Application eSign',
              isCompleted: false,
              timestamp: '29 Jan, 2025 (03:41 PM)',
              isAwaiting: true,
            ),
          ],
        ),
      ],
    );
  }
}
