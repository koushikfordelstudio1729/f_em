class DelegateToSomeoneEntity {
  final String name;
  final String email;
  final String reason;

  const DelegateToSomeoneEntity({
    this.email = '',
    this.name = '',
    this.reason = '',
  });

  DelegateToSomeoneEntity copyWith({
    String? email,
    String? name,
    String? reason,
  }) {
    return DelegateToSomeoneEntity(
      email: email ?? this.email,
      name: name ?? this.name,
      reason: reason ?? this.reason,
    );
  }

  @override
  String toString() {
    return 'DelegateToSomeoneEntity(email: $email, name: $name, reason: $reason)';
  }
}
