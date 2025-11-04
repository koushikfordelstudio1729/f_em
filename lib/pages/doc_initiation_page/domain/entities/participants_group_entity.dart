import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class ParticipantsGroupEntity {
  final String? groupName;
  final List<ParticipantEntity> participants;
  final WorkflowType? workflowtype;
  final ParticipantRole? role;
  final CompanyEntity? company;

  const ParticipantsGroupEntity({
    this.groupName,
    this.participants = const [],
    this.workflowtype,
    this.company,
    this.role,
  });

  ParticipantsGroupEntity copyWith({
    String? groupName,
    List<ParticipantEntity>? participants,
    WorkflowType? workflowtype,
    CompanyEntity? company,
    ParticipantRole? role,
  }) {
    return ParticipantsGroupEntity(
      groupName: groupName ?? this.groupName,
      participants: participants ?? this.participants,
      workflowtype: workflowtype ?? this.workflowtype,
      company: company ?? this.company,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'groupName': groupName,
      'participants': participants,
      'workflowtype': workflowtype,
      'company': company,
      'role': role,
    };
  }

  factory ParticipantsGroupEntity.fromJson(Map<String, dynamic> json) {
    return ParticipantsGroupEntity(
      groupName: json['groupName'],
      participants: json['participants'],
      workflowtype: json['workflowtype'],
      company: json['company'],
      role: json['role'],
    );
  }

  @override
  String toString() {
    return 'ParticipantsGroupEntity(groupName: $groupName, participants: $participants, workflowtype: $workflowtype, company: $company, role: $role)';
  }
}
