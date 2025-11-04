class CertificateEntity {
  final String id;
  final String name;
  final String fileName;
  final String downloadUrl;
  final DateTime createdAt;
  final DateTime expiryDate;
  final String status;
  final String type;
  final String email;

  CertificateEntity({
    required this.id,
    required this.name,
    required this.fileName,
    required this.downloadUrl,
    required this.createdAt,
    required this.expiryDate,
    required this.status,
    required this.type,
    this.email = '',
  });

  CertificateEntity copyWith({
    String? id,
    String? name,
    String? fileName,
    String? downloadUrl,
    DateTime? createdAt,
    DateTime? expiryDate,
    String? status,
    String? type,
    String? email,
  }) {
    return CertificateEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      fileName: fileName ?? this.fileName,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      createdAt: createdAt ?? this.createdAt,
      expiryDate: expiryDate ?? this.expiryDate,
      status: status ?? this.status,
      type: type ?? this.type,
      email: email ?? this.email,
    );
  }
}
