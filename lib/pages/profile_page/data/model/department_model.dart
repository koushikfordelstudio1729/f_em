
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';

class DepartmentModel {
  final int? departmentID;
  final String? departmentName;
  DepartmentModel({required this.departmentName, required this.departmentID});

  factory DepartmentModel.fromJson(Map<String, dynamic> json)
  {
   return DepartmentModel(departmentName: Utils.getValue<String>(json, 'departmentName'), departmentID: Utils.getValue<int>(json, 'departmentID'),) ;
  }

  DepartmentsEntity toEntity()
  {
    return DepartmentsEntity(departmentID: departmentID??0, departmentName: departmentName??'');
  } 
}