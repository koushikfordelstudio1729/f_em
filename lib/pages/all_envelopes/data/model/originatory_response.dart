import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/originatory_entity.dart';

class OriginatoryResponse {
  String? emailID;
	String? name;

	OriginatoryResponse({this.emailID, this.name});

	OriginatoryResponse.fromJson(Map<String, dynamic> json) {
		emailID = json['EmailID'];
		name = json['Name'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['EmailID'] = this.emailID;
		data['Name'] = this.name;
		return data;
	}

  OriginatoryEntity toEntity(){
    return OriginatoryEntity(
      emailID: emailID ?? '', 
      name: name ?? '',
      );
  }
}