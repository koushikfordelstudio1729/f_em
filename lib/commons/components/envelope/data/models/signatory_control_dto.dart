class SignatoryControlDto {
  final int controlType;
  final String? controlValue;
  final String? dataControlId;
  final String? fontColor;
  final int fontSize;
  final String? fontType;
  final int height;
  final int includeInQRCode;
  final int isBold;
  final int isItalic;
  final int isMandatory;
  final int? signatureVisibility;
  final int left;
  final int mandatory;
  final int maxLength;
  final int multiLine;
  final String pageNumber;
  final String? placeholder;
  final String? textAlign;
  final int top;
  final int width;
  // final String? modeOfSignature;
  final String? groupName;

  SignatoryControlDto({
    required this.controlType,
    this.controlValue,
    this.dataControlId,
    this.fontColor,
    required this.fontSize,
    this.fontType,
    required this.height,
    required this.includeInQRCode,
    required this.isBold,
    required this.isItalic,
    required this.isMandatory,
    required this.left,
    required this.mandatory,
    required this.maxLength,
    required this.multiLine,
    required this.pageNumber,
    this.placeholder,
    this.textAlign,
    required this.top,
    required this.width,
    this.groupName,
    this.signatureVisibility,
    // this.modeOfSignature,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'ControlType': controlType,
      'FontSize': fontSize,
      'Height': height,
      'IncludeInQRCode': includeInQRCode,
      'IsBold': isBold,
      'IsItalic': isItalic,
      'IsMandatory': isMandatory,
      'Left': left,
      'Mandatory': mandatory,
      'MaxLength': maxLength,
      'MultiLine': multiLine,
      'PageNumber': pageNumber,
      'Top': top,
      'Width': width,
      // if(modeOfSignature != null) 'ModeOfSignature': modeOfSignature,
      if (groupName != null) 'GroupName': groupName,
      if (signatureVisibility != null)
        'SignatureVisibility': signatureVisibility,
    };

    if (controlValue != null) data['ControlValue'] = controlValue;
    if (dataControlId != null) data['DataControlId'] = dataControlId;
    if (fontColor != null) data['FontColor'] = fontColor;
    if (fontType != null) data['FontType'] = fontType;
    if (placeholder != null) data['Placeholder'] = placeholder;
    if (textAlign != null) data['TextAlign'] = textAlign;

    return data;
  }
}
