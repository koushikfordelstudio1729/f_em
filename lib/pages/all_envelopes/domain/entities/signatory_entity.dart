class SignatoryEntity {
  final int? documentID;
  final int? pfDocumentId;
  final bool? isReviewer;
  final String? emailID;
  final String? name;
  final String? statusID;
  final double? left;
  final double? top;
  final double? width;
  final double? height;
  dynamic signaturePage;
  dynamic pageNo;
  int subscriberId;

  SignatoryEntity({
    required this.documentID,
    required this.pfDocumentId,
    required this.isReviewer,
    required this.emailID,
    required this.name,
    required this.statusID,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.signaturePage,
    required this.subscriberId,
  });

}