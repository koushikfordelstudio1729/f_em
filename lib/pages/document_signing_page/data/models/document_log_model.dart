import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:intl/intl.dart';

class DocumentLogModel {
  final String? dateTime;
  final String? userEmail;
  final String? action;
  final String? ipAddress;
  final String? browserDetails;

  DocumentLogModel(
      {this.dateTime,
      this.userEmail,
      this.action,
      this.ipAddress,
      this.browserDetails});

  factory DocumentLogModel.fromJson(Map<String, dynamic> json) {
    return DocumentLogModel(
        dateTime: json['DateTime'],
        userEmail: json['UserEmail'],
        action: json['Action'],
        ipAddress: json['IPAddress'],
        browserDetails: json['BrowserDetails']);
  }

  // copyWith method
  DocumentLogModel copyWith({
    String? dateTime,
    String? userEmail,
    String? action,
    String? ipAddress,
    String? browserDetails,
  }) {
    return DocumentLogModel(
      dateTime: dateTime ?? this.dateTime,
      userEmail: userEmail ?? this.userEmail,
      action: action ?? this.action,
      ipAddress: ipAddress ?? this.ipAddress,
      browserDetails: browserDetails ?? this.browserDetails,
    );
  }

  // Convert Model to Entity for business logic use
  DocumentLogEntity toEntity() {
    try {
      // Check for null or empty dateTime
      if (dateTime == null || dateTime!.trim().isEmpty) {
        throw const FormatException("DateTime is null or empty");
      }

      // Parse and format the date
      final parsedDate = DateTime.tryParse(dateTime!.trim());
      if (parsedDate == null) {
        throw FormatException("Invalid DateTime format: '$dateTime'");
      }

      final date = DateFormat("MMM dd, yyyy");
      final time = DateFormat("HH:mm:ss");
      String formattedDate = date.format(parsedDate);
      String formattedTime = time.format(parsedDate);

      // Handle email and name
      List<String> emailParts = (userEmail ?? '').split(',');
      String name = emailParts[0].trim();
      String email = emailParts.length > 1 ? emailParts[1].trim() : '';

      // Generate initials from name
      List<String> nameParts = name.split(' ');
      String initials = nameParts
          .where((part) => part.isNotEmpty)
          .map((part) => part[0])
          .join('')
          .toUpperCase();
      if (initials.length > 2) {
        initials = initials.substring(0, 2);
      }

      return DocumentLogEntity(
        userName: name,
        userEmail: email,
        date: formattedDate,
        time: formattedTime,
        action: action,
        ipAddress: ipAddress,
        browserDetails: browserDetails,
      );
    } catch (e) {
      print('Error in toEntity conversion: $e');
      rethrow;
    }
  }
}
