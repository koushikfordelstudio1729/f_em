class DocumentLogEntity {
  final String? date;
  final String? time;
  final String? userName;
  final String? userEmail;
  final String? action;
  final String? ipAddress;
  final String? browserDetails;

  DocumentLogEntity({
    this.date,
    this.time,
    this.userName,
    this.userEmail,
    this.action,
    this.ipAddress,
    this.browserDetails
  });
  DocumentLogEntity copyWith({
    String? dateTime,
    String? userName,
    String? userEmail,
    String? action,
    String? ipAddress,
    String? browserDetails,
  }) {
    return DocumentLogEntity(
      date: date ?? this.date,
      time: time ?? this.time,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      action: action ?? this.action,
      ipAddress: ipAddress ?? this.ipAddress,
      browserDetails: browserDetails ?? this.browserDetails,
    );
  }

  // to string method implementation
  @override
  String toString() {
    return 'DocumentLogEntity(date: $date, time: $time, userName: $userName, userEmail: $userEmail, action: $action, ipAddress: $ipAddress), browserDetails: $browserDetails)';
  }
}
