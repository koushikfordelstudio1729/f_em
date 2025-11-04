import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';

class CountryModel {
  final String? countryName;
  final String? countryCode;
  CountryModel({required this.countryName, required this.countryCode});

  factory CountryModel.fromJson(Map<String, dynamic> json)
  {
   return CountryModel(countryName: Utils.getValue<String>(json, 'countryName'), countryCode: Utils.getValue<String>(json, 'countryCode'),) ;
  }

  CountryEntity toEntity()
  {
    return CountryEntity(countryName: countryName??'', countryCode: countryCode??'');
  }
}