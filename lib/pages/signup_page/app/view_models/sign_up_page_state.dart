import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';

class SignUpPageState {
  final UserEntity user;
  final bool isLoading;
  final DataRegionEntity? selectedRegion;
  final bool emailAlreadyExists;

  SignUpPageState({
    UserEntity? user,
    this.isLoading = false,
    this.selectedRegion,
    this.emailAlreadyExists = false,
  }) : user = user ?? const UserEntity();

  SignUpPageState copyWith({
    UserEntity? user,
    bool? isLoading,
    DataRegionEntity? selectedRegion,
    bool? emailAlreadyExists,
  }) {
    return SignUpPageState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      emailAlreadyExists: emailAlreadyExists ?? this.emailAlreadyExists,
    );
  }

  @override
  String toString() {
    return 'SignUpPageState(user: $user, isLoading: $isLoading, selectedRegion: $selectedRegion, emailAlreadyExists: $emailAlreadyExists)';
  }

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'isLoading': isLoading,
      'selectedRegion': selectedRegion?.toJson(),
    };
  }
}
