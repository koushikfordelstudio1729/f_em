class Signatory {
  final int mailSendingOptions;
  final String? signatureImage;
  final int subscriberId;

  Signatory({
    required this.mailSendingOptions,
    this.signatureImage,
    required this.subscriberId,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'MailSendingOptions': mailSendingOptions,
      'SubscriberId': subscriberId,
    };

    if (signatureImage != null) {
      data['SignatureImage'] = signatureImage;
    }

    return data;
  }
}
