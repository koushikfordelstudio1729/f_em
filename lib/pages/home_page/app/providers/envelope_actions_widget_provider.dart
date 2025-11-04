import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/envelope_actions_widget_viewmodel.dart';

final envelopeActionsWidgetProvider =
    StateNotifierProvider<EnvelopeActionsWidgetViewModel, bool>(
  (ref) {
    return EnvelopeActionsWidgetViewModel();
  },
)..registerProvider();
