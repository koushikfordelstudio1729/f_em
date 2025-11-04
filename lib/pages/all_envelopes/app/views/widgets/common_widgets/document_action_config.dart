class DocumentActionConfig {

  final Map<String, bool> flags;
  final int documentId;

  DocumentActionConfig({
    required Map<String, bool> flags,
    this.documentId = 0,
  }) : flags = Map.unmodifiable(flags);

  Map<String, dynamic> toMap() => flags;

  static Map<String, bool> defaultFlags() => {
    'isRecallNeeded': false,
    'isMarkAsInactive': false,
    'isSendRemainder': false,
    'isLinkenvelope': false,
    'isCertificate': false,
    'isvalidationReport': false,
    'isComment': false,
    'isInitiate': false,
    'isDownload': false,
    'isShare': false,
    'isRemarks': false,
    'isDelete': false,
    'isSigningOrder': false,
    'isDecline': false,
    'isAttachment': false,
    'isCustomStatus': false,
  };
}

DocumentActionConfig? _getActionConfig({
  required String status,
  int? documentId,
}) {
  final defaultFlags = DocumentActionConfig.defaultFlags();
  
  final configMap = {
    'Inactive': {
      'isDelete': true,
    },
    'Completed': {
      'isSigningOrder': true,
      'isLinkenvelope': true,
      'isCertificate': true,
      'isvalidationReport': true,
      'isComment': true,
      'isCustomStatus': true,
      'isDownload': true,
      'isShare': true,
    },
    'Cosign-Pending': {
      'isRecallNeeded': true,
      'isSigningOrder': true,
      'isMarkAsInactive': true,
      'isSendRemainder': true,
      'isComment': true,
      'isDownload': true,
      'isShare': true,
    },
    'Pending': {
      'isSigningOrder': true,
      'isComment': true,
      'isDownload': true,
      'isShare': true,
    },
    'Declined': {
      'isSigningOrder': true,
      'isRemarks': true,
      'isAttachment': true,
    },
    'Recalled': {
      'isSigningOrder': true,
      'isRemarks': true,
      'isAttachment': true,
    },
    'Drafts': {
      'isMarkAsInactive': true,
      'isComment': true,
      'isInitiate': true,
      'isShare': true,
      'isAttachment': true,
    },
    'Initiate': {
      'isMarkAsInactive': true,
      'isComment': true,
      'isInitiate': true,
      'isShare': true,
      'isAttachment': true,
    },
  };

  if (!configMap.containsKey(status)) return null;

  final flags = Map<String, bool>.from(defaultFlags)
    ..addAll(configMap[status]!);

  return DocumentActionConfig(
    flags: flags,
    documentId: documentId ?? 0,
  );
}