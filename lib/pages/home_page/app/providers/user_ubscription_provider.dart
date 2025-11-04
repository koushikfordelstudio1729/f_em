import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/user_subscription_viewmodel.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';

// UserSubscriptionProvider uses HomePageState to determine subscription info
final userSubscriptionProvider = ChangeNotifierProvider((ref) {
  final homePageState = ref.watch(homePageProvider);
  return UserSubscriptionViewModel(homePageState);
});
