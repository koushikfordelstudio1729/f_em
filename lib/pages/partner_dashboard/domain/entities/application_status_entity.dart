class ApplicationStatusEntity {
  final String name;
  final String productType;
  final int price;
  final int? supportPrice; // null means "-"
  final String paymentStatus;
  final String kycStatus;
  final DateTime createdDate;

  ApplicationStatusEntity({
    required this.name,
    required this.productType,
    required this.price,
    this.supportPrice,
    required this.paymentStatus,
    required this.kycStatus,
    required this.createdDate,
  });
}
