import 'package:em_signer_flutter/pages/home_page/app/viewmodels/bottom_nav_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Create a ChangeNotifierProvider for the BottomNavViewModel
final bottomNavProvider = ChangeNotifierProvider<BottomNavViewModel>((ref) {
  return BottomNavViewModel();
});
