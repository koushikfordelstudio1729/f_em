class InitiatorEntity {

  final String? name;
  final String? email;
  final String? companyName;
  final int? subscriberId;

  InitiatorEntity(this.name, this.email, this.companyName, this.subscriberId);

  @override
  String toString(){
    return 'InitiatorEntity(name: $name, email: $email, companyName: $companyName, subscriberId: $subscriberId)';
  }

}