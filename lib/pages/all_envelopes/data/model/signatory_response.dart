import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signatory_entity.dart';

class SignatoryResponse {
  int? documentId;
	int? pfDocumentId;
	bool? isReviewer;
	String? emailID;
	String? name;
	String? statusID;
	double? left;
	double? top;
	double? width;
	double? height;
	dynamic? sinaturePage;
	dynamic? pageNo;
	int? subscriberId;

	SignatoryResponse({this.documentId, this.pfDocumentId, this.isReviewer, this.emailID, this.name, this.statusID, this.left, this.top, this.width, this.height, this.sinaturePage, this.pageNo, this.subscriberId});

	SignatoryResponse.fromJson(Map<String, dynamic> json) {
		documentId = json['DocumentId'];
		pfDocumentId = json['PfDocumentId'];
		isReviewer = json['IsReviewer'];
		emailID = json['EmailID'];
		name = json['Name'];
		statusID = json['StatusID'];
		left = json['Left'];
		top = json['Top'];
		width = json['Width'];
		height = json['Height'];
		sinaturePage = json['SinaturePage'];
		pageNo = json['PageNo'];
		subscriberId = json['SubscriberId'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['DocumentId'] = this.documentId;
		data['PfDocumentId'] = this.pfDocumentId;
		data['IsReviewer'] = this.isReviewer;
		data['EmailID'] = this.emailID;
		data['Name'] = this.name;
		data['StatusID'] = this.statusID;
		data['Left'] = this.left;
		data['Top'] = this.top;
		data['Width'] = this.width;
		data['Height'] = this.height;
		data['SinaturePage'] = this.sinaturePage;
		data['PageNo'] = this.pageNo;
		data['SubscriberId'] = this.subscriberId;
		return data;
	}

  SignatoryEntity toEntity(){
    return SignatoryEntity(
      documentID: documentId ?? 0, 
      pfDocumentId: pfDocumentId ?? 0, 
      isReviewer: isReviewer ?? false, 
      emailID: emailID ?? '', 
      name: name ?? '', 
      statusID: statusID ?? '', 
      left: left ?? 0.0, 
      top: top ?? 0.0, 
      width: width ?? 0.0, 
      height: height ?? 0.0, 
      signaturePage: sinaturePage , 
      subscriberId: subscriberId ?? 0);
  }

  
}