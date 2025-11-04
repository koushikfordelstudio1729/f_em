import 'package:em_signer_flutter/pages/partner_dashboard/app/viewmodels/partner_dashboard_state.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/viewmodels/partner_dashboard_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final partnerDashboardProvider = StateNotifierProvider<PartnerDashboardViewmodel, PartnerDashboardState>(
  (ref) => PartnerDashboardViewmodel(),
);