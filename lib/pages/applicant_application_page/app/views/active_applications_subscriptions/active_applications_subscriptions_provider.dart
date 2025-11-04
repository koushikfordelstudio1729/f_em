import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_state.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final activeApplicationsSubscriptionsProvider =
    StateNotifierProvider<ActiveApplicationsSubscriptionsViewmodel,
        ActiveApplicationsSubscriptionsState>(
  (ref) => ActiveApplicationsSubscriptionsViewmodel(),
);