abstract class BaseTemplateEntity {
  final int id;
  final String name;
  final int type;
  final bool isFolder;

  BaseTemplateEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.isFolder,
  });
}
