import 'package:em_signer_flutter/commons/components/video_verification/video_recording_state.dart';
import 'package:em_signer_flutter/commons/components/video_verification/video_recording_viewmodel.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final videoRecordingProvider =
    StateNotifierProvider<VideoRecordingViewModel, VideoRecordingState>((ref) {
  return VideoRecordingViewModel();
})
      ..registerProvider();
