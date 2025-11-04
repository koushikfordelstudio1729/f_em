import 'package:em_signer_flutter/commons/domain/entities/geofencing_entity.dart';

class GeofencingModel {
  final int profileId;
  final String profileName;
  final double radius;
  final double latitude;
  final double longitude;
  final int isMandatory;

  GeofencingModel({
    required this.profileId,
    required this.profileName,
    required this.radius,
    required this.latitude,
    required this.longitude,
    required this.isMandatory,
  });

  Map<String, dynamic> toJson() {
    return {
      'ProfileId': profileId,
      'ProfileName': profileName,
      'Radius': radius,
      'Latitude': latitude,
      'Longitude': longitude,
      'IsMandatory': isMandatory,
    };
  }

  factory GeofencingModel.fromJson(Map<String, dynamic> json) {
    return GeofencingModel(
      profileId: json['ProfileId'],
      profileName: json['ProfileName'].toString(),
      radius: json['Radius'],
      latitude: json['Latitude'],
      longitude: json['Longitude'],
      isMandatory: json['IsMandatory'] is int ? json['IsMandatory'] : null,
    );
  }

  GeofencingEntity toEntity() {
    return GeofencingEntity(
      profileId: profileId.toString(),
      profileName: profileName,
      radius: radius,
      latitude: latitude,
      longitude: longitude,
      isMandatory: isMandatory,
    );
  }

  // Updated list conversion methods with better type safety
  static List<GeofencingModel>? fromJsonList(dynamic list) {
    if (list == null) return null;
    if (list is! List) return null;

    try {
      return list
          .map((e) => e is Map<String, dynamic>
              ? GeofencingModel.fromJson(e)
              : GeofencingModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      print('Error converting geofensing list: $e');
      return [];
    }
  }

  static List<Map<String, dynamic>>? toJsonList(List<GeofencingModel>? models) {
    if (models == null) return null;
    return models.map((e) => e.toJson()).toList();
  }
}
