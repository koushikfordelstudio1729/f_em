class InfoItem {
  final String label;
  final String value;

  const InfoItem({
    required this.label,
    required this.value,
  });
}

class InfoCardGroupEntity {
  final List<List<InfoItem>> cardGroups; // Each list is one card
  final String? iconAsset;

  const InfoCardGroupEntity({
    required this.cardGroups,
    this.iconAsset,
  });
}
