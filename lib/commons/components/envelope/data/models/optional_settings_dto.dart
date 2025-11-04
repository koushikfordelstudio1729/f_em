// "OptionalSettings": {
//             "EnvelopExpirey": 2,
//             "Reminder": 1,
//             "WaterMark": "sample",
//             "AdditionalMessage": "holla neighbour"
//         }

class OptionalSettingsDto {
  int? envelopeExpirey;
  int? reminder;
  String? waterMark;
  String? additionalMessage;

  OptionalSettingsDto(
      {this.envelopeExpirey,
      this.reminder,
      this.waterMark,
      this.additionalMessage});

  OptionalSettingsDto copyWith({
    int? envelopeExpirey,
    int? reminder,
    String? waterMark,
    String? additionalMessage,
  }) =>
      OptionalSettingsDto(
        envelopeExpirey: envelopeExpirey ?? this.envelopeExpirey,
        reminder: reminder ?? this.reminder,
        waterMark: waterMark ?? this.waterMark,
        additionalMessage: additionalMessage ?? this.additionalMessage,
      );

  OptionalSettingsDto.fromJson(Map<String, dynamic> json) {
    envelopeExpirey = json['EnvelopExpirey'];
    reminder = json['Reminder'];
    waterMark = json['WaterMark'];
    additionalMessage = json['AdditionalMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (envelopeExpirey != null) data['EnvelopExpirey'] = envelopeExpirey;
    if (reminder != null) data['Reminder'] = reminder;
    if (waterMark != null) data['WaterMark'] = waterMark;
    if (additionalMessage != null) {
      data['AdditionalMessage'] = additionalMessage;
    }
    return data;
  }
}
