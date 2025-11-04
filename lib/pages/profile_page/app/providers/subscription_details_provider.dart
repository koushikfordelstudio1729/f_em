import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/subscription_detials_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final subscriptionDetailsProvider = StateProvider<SubscriptionDetialsViewmodel>((ref)
{
  final profiledetails = ref.watch(profileDataProvider);
  return SubscriptionDetialsViewmodel(profiledetails);
});