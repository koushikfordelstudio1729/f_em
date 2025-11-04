import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';

class InitialsPlaceholderEntity {
  final String id;
  final UserEntity assignee;

  InitialsPlaceholderEntity({
    required this.id,
    required this.assignee,
  });
}
