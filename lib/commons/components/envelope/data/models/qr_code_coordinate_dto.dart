class QRCodeCoordinateDto {
  final int left;
  final int top;
  final int width;
  final int height;
  final String pageNumber;
  final String selectedPage;

  QRCodeCoordinateDto({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.pageNumber,
    required this.selectedPage,
  });

   Map<String, dynamic> toJson() {
    return {
      'Left': left,
      'Top': top,
      'Width': width,
      'Height': height,
      'PageNumber': pageNumber,
      'SelectedPage': selectedPage,
    };
  }
}
