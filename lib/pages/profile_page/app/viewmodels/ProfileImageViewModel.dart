import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_image_picker_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class ProfielImageViewModel extends StateNotifier<String?> {
  final ImagePicker _picker = ImagePicker();
  ProfielImageViewModel() : super(null);

  Future<void> pickImage(
      ImageSource source, BuildContext context, WidgetRef ref) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      final bytes = await File(pickedFile.path).readAsBytes();

      final fileSizeInKB = bytes.length / 1024;

      // if (fileSizeInKB > 200) {
      //   // File is too large
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     const ErrorSnackbarWidget(
      //             message:
      //                 'Image is too large. Please select an image under 200KB.')
      //         .createSnackBar(),
      //   );

      //   return;
      // }

      // Convert bytes to Base64
      final base64String = base64Encode(bytes);
      state = base64String;
      ref.read(profileDataProvider.notifier).updateProfileImage(base64String);
      ref
          .read(profileDataProvider.notifier)
          .updateProfieDetailsMap('ProfileImageData', state ?? '', null);
      Navigator.pop(context);
    }
  }

  void removeImage(BuildContext context, WidgetRef ref) {
    state = null;
    ref.read(profileDataProvider.notifier).updateProfileImage('');
    ref
        .read(profileDataProvider.notifier)
        .updateProfieDetailsMap('ProfileImageData', state ?? '', null);
    ref.invalidate(profieImageProvider);
    Navigator.pop(context);
  }
}
