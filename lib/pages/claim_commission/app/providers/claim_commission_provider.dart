import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/viewmodels/claim_commission_state.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/viewmodels/claim_commission_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final claimCommissionProvider = StateNotifierProvider<
    ClaimCommissionViewmodel, ClaimCommissionState>(
  (ref) {
    return ClaimCommissionViewmodel(ref.read(navigationServiceProvider));
  },
)..registerProvider();
