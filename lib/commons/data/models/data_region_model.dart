import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';

class DataRegionModel {
  final String? emailId;
  final String? region;
  final String? domain;
  final String? source;
  final String? Region;
  final int? regionId;
  final String? regionCode;
  final String? APIENDpoint;

  DataRegionModel({
    this.emailId,
    this.region,
    this.domain,
    this.source,
    this.regionId,
    this.Region,
    this.regionCode,
    this.APIENDpoint,
  });

  // Convert the Model to a Map (for local storage or POST requests)
  Map<String, dynamic> toJson() {
    return {
      'emailId': emailId,
      'region': region,
      'domain': domain,
      'source': source,
      'regionId': regionId,
      'Region': Region,
      'regionCode': regionCode,
      'apiEndpoint': APIENDpoint,
    };
  }

  // Convert the response JSON to a DataRegionModel
  factory DataRegionModel.fromJson(Map<String, dynamic> json) {
    return DataRegionModel(
      emailId: Utils.getValue<String>(json, 'emailId'),
      region: Utils.getValue<String>(json, 'region'),
      domain: Utils.getValue<String>(json, 'domain'),
      source: Utils.getValue<String>(json, 'source'),
      regionId: Utils.getValue<int>(json, 'RegionId'),
      Region: Utils.getValue<String>(json, 'region') ??
          Utils.getValue<String>(json, 'Region'),
      APIENDpoint: Utils.getValue<String>(json, 'APIENDpoint'),
    );
  }

  // Convert DataRegionModel to DataRegionEntity for business logic use
  DataRegionEntity toEntity() {
    return DataRegionEntity(
      name: Region ?? '',
      APIENDpoint: APIENDpoint,
      regionId: regionId.toString(),
      regionCode: regionCode.toString(),
    );
  }
}
