import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/viewmodels/user_signing_details_state.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class UserSigningDetailsViewmodel extends StateNotifier<UserSigningDetailsState>
    with ResettableNotifier<UserSigningDetailsState> {
  UserSigningDetailsViewmodel() : super(UserSigningDetailsState());

  Future<void> pickImageAndStoreAsBase64(
      WidgetRef ref, BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        final file = File(image.path);
        final bytes = await file.readAsBytes();
        final fileSizeInKB = bytes.length / 1024;

        if (fileSizeInKB > 200) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const ErrorSnackbarWidget(
                      message:
                          'Image is too large. Please select an image under 200KB.')
                  .createSnackBar(),
            );
          }
          return;
        }

        final base64String = base64Encode(bytes);
        state =
            state.copyWith(uploadedPhoto: base64String, imageName: image.name);
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  clearImage() {
    state = state.copyWith(uploadedPhoto: '', imageName: '');
  }

  @override
  void reset() {
    state = UserSigningDetailsState();
  }
}
