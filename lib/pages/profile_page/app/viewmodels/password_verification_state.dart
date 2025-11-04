import 'package:equatable/equatable.dart';

enum PasswordVerificationStatus { initial, loading, success, error }

class PasswordVerificationState extends Equatable {
  final PasswordVerificationStatus status;
  final String? errorMessage;

  const PasswordVerificationState({
    this.status = PasswordVerificationStatus.initial,
    this.errorMessage,
  });

  PasswordVerificationState copyWith({
    PasswordVerificationStatus? status,
    String? errorMessage,
  }) {
    return PasswordVerificationState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
