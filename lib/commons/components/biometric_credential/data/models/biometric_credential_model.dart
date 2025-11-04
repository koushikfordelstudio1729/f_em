// lib/commons/components/biometric_credential/data/models/biometric_credential_model.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/biometric_credential_entity.dart';

class BiometricCredentialModel extends Equatable {
  final String username;
  final String password;

  const BiometricCredentialModel({
    required this.username,
    required this.password,
  });

  /// Convert to entity
  BiometricCredentialEntity toEntity() => BiometricCredentialEntity(
        username: username,
        password: password,
      );

  /// Create from entity
  factory BiometricCredentialModel.fromEntity(
      BiometricCredentialEntity entity) {
    return BiometricCredentialModel(
      username: entity.username,
      password: entity.password,
    );
  }

  /// JSON serialization
  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
      };

  /// JSON deserialization
  factory BiometricCredentialModel.fromJson(Map<String, dynamic> json) {
    return BiometricCredentialModel(
      username: json['username'] as String,
      password: json['password'] as String,
    );
  }

  @override
  List<Object?> get props => [username, password];
}
