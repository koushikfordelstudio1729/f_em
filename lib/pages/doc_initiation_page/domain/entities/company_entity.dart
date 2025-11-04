class CompanyEntity {
  final String name;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? zipCode;

  const CompanyEntity({
    this.name = '',
    this.address,
    this.city,
    this.state,
    this.country,
    this.zipCode,
  });
}
