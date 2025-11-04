class GeofencingEntity {
  final String profileId;
  final String profileName;
  final double radius;
  final double latitude;
  final double longitude;
  final int isMandatory;

  GeofencingEntity({
    required this.profileId,
    required this.profileName,
    required this.radius,
    required this.latitude,
    required this.longitude,
    required this.isMandatory,
  });

  GeofencingEntity copyWith({
    String? profileId,
    String? profileName,
    double? radius,
    double? latitude,
    double? longitude,
    int? isMandatory,
  }) {
    return GeofencingEntity(
      profileId: profileId ?? this.profileId,
      profileName: profileName ?? this.profileName,
      radius: radius ?? this.radius,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isMandatory: isMandatory ?? this.isMandatory,
    );
  }

  @override
  String toString() {
    return 'GeofencingEntity(profileId: $profileId, profileName: $profileName, radius: $radius, latitude: $latitude, longitude: $longitude, isMandatory: $isMandatory)';
  }

  // Deserialization method
  factory GeofencingEntity.fromJson(Map<String, dynamic> json) {
    return GeofencingEntity(
      profileId: json['ProfileId'],
      profileName: json['ProfileName'],
      radius: json['Radius'],
      latitude: json['Latitude'],
      longitude: json['Longitude'],
      isMandatory: json['IsMandatory'],
    );
  }
}
