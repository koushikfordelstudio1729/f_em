import 'dart:io';

import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/ProfileImageViewModel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profieImageProvider = StateNotifierProvider<ProfielImageViewModel, String?>((ref) {
  return ProfielImageViewModel();
},);

