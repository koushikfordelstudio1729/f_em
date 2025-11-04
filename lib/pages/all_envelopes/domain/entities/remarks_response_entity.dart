class RemarksResponseEntity {

  final int? recalledBy;
  final String? recalledTime;
  final String? remarks;

  RemarksResponseEntity({required this.recalledBy, required this.recalledTime, required this.remarks});

  RemarksResponseEntity copyWith({
    required  int recalledBy,
    required  final String recalledtime,
    required final String remarks,
  }){
    return RemarksResponseEntity(
      recalledBy: recalledBy, 
      recalledTime: recalledTime, 
      remarks: remarks);
  }


}