// {
//             "SubscriberId": 32346,
//             "FullName": "Mobile Int User",
//             "Email_Id": "mobileprofuserint@yopmail.com",
//             "IsActive": false,
//             "UserType": 0
//         }

class UsersForDelegateModel {
  final int subscriberId;
  final String fullName;
  final String emailId;
  final bool isActive;
  final int userType;

  const UsersForDelegateModel({
    required this.subscriberId,
    required this.fullName,
    required this.emailId,
    required this.isActive,
    required this.userType,
  });

  // fromJson factory constructor
  factory UsersForDelegateModel.fromJson(Map<String, dynamic> json) {
    return UsersForDelegateModel(
      subscriberId: json['SubscriberId'] as int,
      fullName: json['FullName'] as String,
      emailId: json['Email_Id'] as String,
      isActive: json['IsActive'] as bool,
      userType: json['UserType'] as int,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'SubscriberId': subscriberId,
      'FullName': fullName,
      'Email_Id': emailId,
      'IsActive': isActive,
      'UserType': userType,
    };
  }
}
