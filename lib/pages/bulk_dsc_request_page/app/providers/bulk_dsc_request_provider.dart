import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/viewmodels/bulk_dsc_request_state.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/viewmodels/bulk_dsc_request_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final bulkDscRequestProvider =
    StateNotifierProvider<BulkDscRequestViewmodel, BulkDscRequestState>(
  (ref) => BulkDscRequestViewmodel(),
) ..registerProvider();
