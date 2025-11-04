class UserSigningDetailsState {
  final String uploadedPhoto;
  final String imageName;

  UserSigningDetailsState({
    this.uploadedPhoto = '',
    this.imageName = '',
  });

  UserSigningDetailsState copyWith({
    String? uploadedPhoto,
    String? imageName,
  }) {
    return UserSigningDetailsState(
      uploadedPhoto: uploadedPhoto ?? this.uploadedPhoto,
      imageName: imageName ?? this.imageName,
    );
  }
}
