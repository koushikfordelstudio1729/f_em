import 'package:equatable/equatable.dart';

class BiometricCredentialEntity extends Equatable {
  final String username;
  final String password;

  const BiometricCredentialEntity({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}
