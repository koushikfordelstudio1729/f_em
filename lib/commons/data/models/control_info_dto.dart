class ControlInfoDTO {
  final List<ControlList> controlList;
  final int pfDocumentId;

  ControlInfoDTO({
    required this.controlList,
    required this.pfDocumentId,
  });

  Map<String, dynamic> toJson() {
    return {
      'ControlList': controlList.map((x) => x.toJson()).toList(),
      'PfDocumentId': pfDocumentId,
    };
  }
}

class ControlList {
  final String controlValue;
  final String dataControlId;

  ControlList({
    required this.controlValue,
    required this.dataControlId,
  });

  Map<String, dynamic> toJson() {
    return {
      'ControlValue': controlValue,
      'DataControlId': dataControlId,
    };
  }
}
