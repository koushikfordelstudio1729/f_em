class CustomListStatusesEntity {
  final bool isSuccess;
  final List<CustomEntity> responses;
  final int? errorCode;
  final List<String>? messages;

  CustomListStatusesEntity({required this.isSuccess, required this.responses, this.errorCode, required this.messages});

  CustomListStatusesEntity copyWith({
    required final bool isSuccess,
    required final List<String>? messages,
    required final int? errorCode,
    required List<CustomEntity>? responses,
  }){
    return CustomListStatusesEntity(isSuccess: isSuccess, responses: responses!, messages: messages!, errorCode: errorCode);
  }
}

class CustomEntity{
  final int? statusID;
  final String? description;

  CustomEntity({required this.statusID, required this.description});

  CustomEntity copyWith({
       final int? statusId,
       final String? description,
  }){
    return CustomEntity(
      statusID: statusId,
      description: description,
    );

  }
}