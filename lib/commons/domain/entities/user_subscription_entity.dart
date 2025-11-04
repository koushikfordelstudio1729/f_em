class UserSubscriptionEntity {
  final bool isActive;
  final int daysRemaining;

  UserSubscriptionEntity({required this.isActive, required this.daysRemaining});

  @override
  String toString() {
    return 'UserSubscriptionEntity(isActive: $isActive, daysRemaining: $daysRemaining)';
  }

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'isActive': isActive,
      'daysRemaining': daysRemaining,
    };
  }

  // Deserialization method
  factory UserSubscriptionEntity.fromJson(Map<String, dynamic> json) {
    return UserSubscriptionEntity(
      isActive: json['isActive'],
      daysRemaining: json['daysRemaining'],
    );
  }
}
