import '../../domain/entities/applicant_enrolment_entity.dart';
import '../../domain/repositories/applicant_enrolment_repository.dart';
import '../datasources/applicant_enrolment_datasource.dart';

/// Implementation that communicates with data source
class ApplicantEnrolmentRepositoryImpl extends ApplicantEnrolmentRepository {
  final ApplicantEnrolmentDatasource datasource;

  ApplicantEnrolmentRepositoryImpl(this.datasource);

  @override
  Future<List<ApplicantEnrolmentEntity>> getSteps() async {
    final result = await datasource.fetchSteps();
    return result.map((e) => e.toEntity()).toList();
  }
}
