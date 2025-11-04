import 'package:video_player/video_player.dart';

class VideoPreviewState {
  final VideoPlayerController? controller;
  final bool isInitialized;
  final bool isPlaying;
  final bool isScrubbing;
  final List<String> thumbnails;

  VideoPreviewState({
    this.controller,
    this.isInitialized = false,
    this.isPlaying = false,
    this.isScrubbing = false,
    this.thumbnails = const [],
  });

  VideoPreviewState copyWith({
    VideoPlayerController? controller,
    bool? isInitialized,
    bool? isPlaying,
    bool? isScrubbing,
    List<String>? thumbnails,
  }) {
    return VideoPreviewState(
      controller: controller ?? this.controller,
      isInitialized: isInitialized ?? this.isInitialized,
      isPlaying: isPlaying ?? this.isPlaying,
      isScrubbing: isScrubbing ?? this.isScrubbing,
      thumbnails: thumbnails ?? this.thumbnails,
    );
  }
}
