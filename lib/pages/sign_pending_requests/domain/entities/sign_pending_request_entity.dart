class SignPendingRequestEntity {
  final String id;
  final String title;
  final String author;
  final DateTime timestamp;
  final String txnId;
  final String status;

  SignPendingRequestEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.timestamp,
    required this.txnId,
    required this.status,
  });
}
