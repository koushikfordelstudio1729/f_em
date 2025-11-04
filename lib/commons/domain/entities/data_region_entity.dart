class DataRegionEntity {
  final String? name;
  final String? code;
  final String? regionId;
  final String? APIENDpoint;
  final String? regionCode;

  DataRegionEntity({this.name, this.code, this.regionId, this.APIENDpoint, this.regionCode});

  @override
  String toString() {
    return 'DataRegionEntity(name: $name, code: $code, regionId: $regionId, APIENDpoint: $APIENDpoint, RegionCode):$regionCode';
  }

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'code': code,
      'regionId': regionId,
      'APIENDpoint': APIENDpoint,
      'regionCode': regionCode,
    };
  }

  // Deserialization method
  factory DataRegionEntity.fromJson(Map<String, dynamic> json) {
    return DataRegionEntity(
      name: json['name'],
      code: json['code'],
      regionId: json['regionId'],
      regionCode: json['Region'],
      APIENDpoint: json['APIENDpoint'],
      
    );
  }
}
