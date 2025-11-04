import '../../domain/entities/remarks_response_entity.dart';

class RemarksResposeModel {
    final int? recalledBy;
    final String? recalledTime;
    final String? remarks;

    RemarksResposeModel({this.recalledBy, this.recalledTime, this.remarks});
    Map<String, dynamic> toJson(){
      return{
        'RecalledBy': recalledBy,
        'RecalledTime': recalledTime,
        'Remarks': remarks,
      };
    }
    factory RemarksResposeModel.fromJson(Map<String, dynamic> json){
      return RemarksResposeModel(
        recalledBy: json['RecalledBy'],
        recalledTime: json['RecalledTime'],
        remarks: json['Remarks']
      );
    }

    RemarksResponseEntity toEntity(){
      return RemarksResponseEntity(
        recalledBy: recalledBy,
        recalledTime: recalledTime,
        remarks: remarks,
          
      );
    }

}