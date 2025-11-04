import 'package:intl/intl.dart';

class ActiveApplicationEntity {
  final String applicationId;
  final String kycStatus;
  final String certifficateName;
  final DateTime validFrom;
  final DateTime validTill;
  final String action;
  final DateTime dscDate;

  ActiveApplicationEntity({
    required this.applicationId,
    required this.kycStatus,
    required this.certifficateName,
    required this.validFrom,
    required this.validTill,
    required this.action,
    required this.dscDate,
  });

  Map<String, dynamic> toMap() {
    final dateFormatter = DateFormat('dd-MM-yyyy');
    return {
      'applicationId': applicationId,
      'action': action,
      'certifficateName': certifficateName,
      'validFrom': dateFormatter.format(validFrom),
      'validTill': dateFormatter.format(validTill),
      'kycStatus': kycStatus,
      'dscDate':  dateFormatter.format(dscDate),
    };
  }
}
