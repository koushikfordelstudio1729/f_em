import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'video_preview_viewmodel.dart';
import 'video_preview_state.dart';

final videoPreviewProvider = StateNotifierProvider.family
    .autoDispose<VideoPreviewViewModel, VideoPreviewState, String>(
        (ref, videoPath) {
  print('🏗️ Creating VideoPreviewProvider for: $videoPath');

  final viewModel = VideoPreviewViewModel(videoPath);

  // Ensure cleanup when provider is disposed
  ref.onDispose(() {
    print('🗑️ VideoPreviewProvider disposing for: $videoPath');
    viewModel.dispose();
  });

  return viewModel;
})
  ..registerProvider();
