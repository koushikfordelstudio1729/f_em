import '../../domain/entities/signing_order_entities/initiator_entity.dart';

class InitiatorModel {

  final String? name;
  final String? email;
  final String? companyName;
  final int? subscriberId;

  InitiatorModel({required this.name, required this.email, required this.companyName, required this.subscriberId});

  factory InitiatorModel.fromJson(Map<String, dynamic> json){
    return InitiatorModel(companyName: json['CompanyName'], 
    email: json['EmailID'],
    name: json['Name'],
    subscriberId: json['SubscriberID']);
  }

  InitiatorEntity toEntity(){
    return InitiatorEntity(name, email, companyName, subscriberId);
  }

}