import 'package:intl/intl.dart';

class ActiveEsignSubscriptionEntity {
  final String planName;
  final String subscriptionId;
  final String status;
  final DateTime startDate;
  final DateTime endDate;

  ActiveEsignSubscriptionEntity({
    required this.planName,
    required this.subscriptionId,
    required this.status,
    required this.startDate,
    required this.endDate,
  });

  Map<String, dynamic> toMap() {
    final dateFormatter = DateFormat('dd-MM-yyyy');
    return {
      'planName': planName,
      'startDate': dateFormatter.format(startDate),
      'endDate': dateFormatter.format(endDate),
      'status': status,
    };
  }
}