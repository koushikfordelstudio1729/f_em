import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/viewmodels/aadhar_ekyc_offline_xml_state.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/viewmodels/aadhar_ekyc_offline_xml_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final aadharEkycOfflineXmlProvider = StateNotifierProvider.autoDispose<
    AadharEkycOfflineXmlViewmodel, AadharEkycOfflineXmlState>(
  (ref) {
    return AadharEkycOfflineXmlViewmodel(
      ref: ref,
      navigationService: ref.read(navigationServiceProvider),
    );
  },
)..registerProvider();
