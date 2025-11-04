import 'package:em_signer_flutter/commons/components/walkthrough/app/viewmodels/walkthrough_position_state.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/viewmodels/walkthrough_position_viewmodel.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final walkthroughPositionProvider = StateNotifierProvider<
    WalkthroughPositionViewModel, WalkthroughPositionState>(
  (ref) => WalkthroughPositionViewModel(),
)..registerProvider();
