import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class SequentialVideoPlayer extends StatefulWidget {
  final List<String> videoPaths;
  final VoidCallback onVideoSubmit;

  const SequentialVideoPlayer({
    super.key,
    required this.videoPaths,
    required this.onVideoSubmit,
  });

  @override
  State<SequentialVideoPlayer> createState() => _SequentialVideoPlayerState();
}

class _SequentialVideoPlayerState extends State<SequentialVideoPlayer> {
  int currentSegmentIndex = 0;
  VideoPlayerController? controller;
  bool isInitialized = false;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    _initializeCurrentSegment();
  }

  Future<void> _initializeCurrentSegment() async {
    if (widget.videoPaths.isEmpty) return;

    try {
      setState(() {
        isInitialized = false;
      });

      await controller?.dispose();

      final videoPath = widget.videoPaths[currentSegmentIndex];
      controller = VideoPlayerController.file(File(videoPath));

      await controller!.initialize();

      // Listen for video completion to auto-advance to next segment
      controller!.addListener(_videoListener);

      setState(() {
        isInitialized = true;
        isPlaying = false;
      });

      // Auto-play the segment
      await controller!.play();
      setState(() {
        isPlaying = true;
      });
    } catch (e) {
      print('Error initializing video segment $currentSegmentIndex: $e');
    }
  }

  void _videoListener() {
    if (controller == null) return;

    final position = controller!.value.position;
    final duration = controller!.value.duration;

    // Check if current segment has finished
    if (position >= duration && duration > Duration.zero) {
      _playNextSegment();
    }
  }

  void _playNextSegment() {
    if (currentSegmentIndex < widget.videoPaths.length - 1) {
      setState(() {
        currentSegmentIndex++;
      });
      _initializeCurrentSegment();
    } else {
      // All segments completed, loop back to first
      setState(() {
        currentSegmentIndex = 0;
      });
      _initializeCurrentSegment();
    }
  }

  void _togglePlayPause() {
    if (controller == null) return;

    if (controller!.value.isPlaying) {
      controller!.pause();
      setState(() {
        isPlaying = false;
      });
    } else {
      controller!.play();
      setState(() {
        isPlaying = true;
      });
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return '${twoDigits(duration.inMinutes)}:${twoDigits(duration.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Icon(Icons.close, color: Colors.black),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Segment ${currentSegmentIndex + 1} of ${widget.videoPaths.length}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 56), // Balance the close button
                ],
              ),
            ),

            // Video player
            Expanded(
              child: Stack(
                children: [
                  if (isInitialized && controller != null)
                    Center(
                      child: AspectRatio(
                        aspectRatio: controller!.value.aspectRatio,
                        child: VideoPlayer(controller!),
                      ),
                    )
                  else
                    const Center(child: CircularProgressIndicator()),

                  // Play/pause overlay
                  if (isInitialized)
                    Positioned.fill(
                      child: GestureDetector(
                        onTap: _togglePlayPause,
                        child: Container(
                          color: Colors.transparent,
                          child: Center(
                            child: AnimatedOpacity(
                              opacity: isPlaying ? 0.0 : 1.0,
                              duration: const Duration(milliseconds: 300),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.7),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: Colors.white,
                                  size: 48,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Video info overlay
                  if (isInitialized && controller != null)
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Segment ${currentSegmentIndex + 1}',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            ),
                            Text(
                              '${_formatDuration(controller!.value.position)} / ${_formatDuration(controller!.value.duration)}',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Bottom controls
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Retake'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: widget.onVideoSubmit,
                      child: const Text('Submit'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller?.removeListener(_videoListener);
    controller?.dispose();
    super.dispose();
  }
}
