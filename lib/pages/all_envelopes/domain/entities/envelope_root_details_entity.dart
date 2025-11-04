import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_details_entity.dart';

class EnvelopeRootDetailsEntity {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final EnvelopeDetailsEntity response;

  EnvelopeRootDetailsEntity({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,
  });
}