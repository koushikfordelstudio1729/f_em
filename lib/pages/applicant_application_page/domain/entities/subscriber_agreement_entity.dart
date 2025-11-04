/// Represents the subscriber agreement in a form usable by the UI.
class SubscriberAgreementEntity {
  final List<String> base64Pages;
  final String fileName;
  final String header;
  final String description;

  SubscriberAgreementEntity({
    required this.base64Pages,
    required this.fileName,
    required this.header,
    required this.description,
  });
}
