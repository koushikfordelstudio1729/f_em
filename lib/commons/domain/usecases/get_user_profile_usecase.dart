import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';
import 'package:flutter/material.dart';

class GetUserProfileUsecase {
  final CentralizedDataRepository repository;

  GetUserProfileUsecase(this.repository);

  Future<UserEntity> call() async {
    try {
      return await repository.getUserProfile();
    } catch (e) {
      print('Error in GetUserProfileUsecase: $e');
      rethrow;
    }
  }
}
