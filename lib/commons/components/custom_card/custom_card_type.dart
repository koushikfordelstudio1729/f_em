class InfoItem {
  final String label;
  final String value;
  final bool isLink;
  final String? linkText; 

  const InfoItem({required this.label, required this.value, this.isLink = false, this.linkText});
}
