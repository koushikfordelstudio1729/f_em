import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import 'video_preview_state.dart';

class VideoPreviewViewModel extends StateNotifier<VideoPreviewState> {
  final String videoPath;
  bool _disposed = false;
  Timer? _positionTimer;

  VideoPreviewViewModel(this.videoPath) : super(VideoPreviewState()) {
    print('🎬 VideoPreviewViewModel created for: $videoPath');

    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    if (_disposed) {
      print(
          '⚠️ VideoPreviewViewModel already disposed, skipping initialization');
      return;
    }

    try {
      print('🚀 Initializing video controller...');
      final controller = VideoPlayerController.file(File(videoPath));
      await controller.initialize();

      if (_disposed) {
        print('⚠️ Disposed during initialization, cleaning up controller');
        await controller.dispose();
        return;
      }

      controller.setLooping(true);
      await controller.play();

      if (!_disposed) {
        state = state.copyWith(
          controller: controller,
          isInitialized: true,
          isPlaying: true,
        );

        _startPositionTimer();

        print('✅ Video controller initialized and playing');
        _generateThumbnails(controller.value.duration.inSeconds);
      }
    } catch (e) {
      print('❌ Error initializing video: $e');
      if (!_disposed) {
        state = state.copyWith(isInitialized: false);
      }
    }
  }

  void _startPositionTimer() {
    _positionTimer?.cancel();
    _positionTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_disposed || state.controller == null) {
        timer.cancel();
        return;
      }

      // Trigger state update to refresh UI with current position
      if (state.controller!.value.isInitialized) {
        // This will trigger a rebuild and update the position display
        state = state.copyWith(
          // We don't need to change anything, just trigger a state update
          isPlaying: state.controller!.value.isPlaying,
        );
      }
    });
  }

  Future<void> _generateThumbnails(int totalSec) async {
    if (_disposed) return;

    try {
      print('📸 Generating thumbnails for ${totalSec}s video...');
      final step = (totalSec ~/ 9).clamp(1, totalSec);
      final List<String> thumbs = [];

      for (int t = 0; t <= totalSec; t += step) {
        if (_disposed) {
          print('⚠️ Disposed during thumbnail generation, stopping');
          break;
        }

        try {
          final thumb = await VideoThumbnail.thumbnailFile(
            video: videoPath,
            imageFormat: ImageFormat.JPEG,
            timeMs: t * 1000,
            maxHeight: 80,
          );
          if (thumb != null && !_disposed) {
            thumbs.add(thumb);
          }
        } catch (e) {
          print('⚠️ Error generating thumbnail at ${t}s: $e');
        }
      }

      if (!_disposed) {
        state = state.copyWith(thumbnails: thumbs);
        print('✅ Generated ${thumbs.length} thumbnails');
      }
    } catch (e) {
      print('❌ Error in thumbnail generation: $e');
    }
  }

  void togglePlayPause() {
    if (_disposed) return;

    final controller = state.controller;
    if (controller == null) return;

    try {
      if (controller.value.isPlaying) {
        print('⏸️ Pausing video');
        controller.pause();
        state = state.copyWith(isPlaying: false);
      } else {
        print('▶️ Playing video');
        controller.play();
        state = state.copyWith(isPlaying: true);
      }
    } catch (e) {
      print('❌ Error toggling play/pause: $e');
    }
  }

  void toggleScrubbing() {
    if (_disposed) return;

    final newScrubbing = !state.isScrubbing;
    print('🔍 Toggling scrubbing: $newScrubbing');
    state = state.copyWith(isScrubbing: newScrubbing);
  }

  void seekTo(Duration position) {
    if (_disposed) return;

    try {
      print('⏭️ Seeking to: ${position.inSeconds}s');
      state.controller?.seekTo(position);
    } catch (e) {
      print('❌ Error seeking: $e');
    }
  }

  @override
  void dispose() {
    if (_disposed) {
      print('⚠️ VideoPreviewViewModel already disposed');
      return;
    }

    print('🗑️ Disposing VideoPreviewViewModel...');
    _disposed = true;

    // Cancel position timer
    _positionTimer?.cancel();
    _positionTimer = null;

    final controller = state.controller;
    if (controller != null) {
      print('⏹️ Stopping and disposing video controller');
      try {
        controller.pause();
        controller.dispose();
      } catch (e) {
        print('⚠️ Error disposing controller: $e');
      }
    }

    for (final thumbPath in state.thumbnails) {
      try {
        final file = File(thumbPath);
        if (file.existsSync()) {
          file.deleteSync(); // Use sync version to avoid async issues during dispose
          print('🗑️ Deleted thumbnail: $thumbPath');
        } else {
          print(
              '⚠️ Thumbnail file already deleted or doesn\'t exist: $thumbPath');
        }
      } catch (e) {
        print('⚠️ Error deleting thumbnail $thumbPath: $e');
        // Continue with other thumbnails even if one fails
      }
    }

    print('✅ VideoPreviewViewModel disposed successfully');
    super.dispose();
  }
}
