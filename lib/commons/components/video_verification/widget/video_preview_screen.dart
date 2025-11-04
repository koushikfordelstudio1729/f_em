import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/video_verification/widget/video_preview_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

class VideoPreviewScreen extends ConsumerStatefulWidget {
  final String videoPath;
  final VoidCallback onVideoSubmit;

  const VideoPreviewScreen({
    super.key,
    required this.videoPath,
    required this.onVideoSubmit,
  });

  @override
  ConsumerState<VideoPreviewScreen> createState() => _VideoPreviewScreenState();
}

class _VideoPreviewScreenState extends ConsumerState<VideoPreviewScreen> {
  bool _isDisposed = false;

  @override
  void dispose() {
    debugPrint('🗑️ VideoPreviewScreen disposing...');
    _isDisposed = true;

    debugPrint('✅ VideoPreviewScreen disposed');
    super.dispose();
  }

  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inMinutes)}:${two(d.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    // Don't build if already disposed
    if (_isDisposed) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final state = ref.watch(videoPreviewProvider(widget.videoPath));
    final viewModel = ref.read(videoPreviewProvider(widget.videoPath).notifier);

    final controller = state.controller;
    final size = MediaQuery.of(context).size;
    final pos = controller?.value.position ?? Duration.zero;
    final dur = controller?.value.duration ?? Duration.zero;
    final percent =
        dur.inMilliseconds > 0 ? pos.inMilliseconds / dur.inMilliseconds : 0.0;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          print('🔙 VideoPreviewScreen popped via system navigation');
          _cleanupVideo();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Top bar
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        print('🔙 Close button tapped');
                        _cleanupVideo();
                        Navigator.of(context).pop();
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(16),
                        child: Icon(Icons.close, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),

              // Video player
              Expanded(
                child: Stack(
                  children: [
                    if (state.isInitialized)
                      Positioned.fill(
                        child: AspectRatio(
                          aspectRatio: controller!.value.aspectRatio,
                          child: VideoPlayer(controller),
                        ),
                      )
                    else
                      const Center(child: CircularProgressIndicator()),
                    if (state.isInitialized)
                      Positioned(
                        bottom: 80,
                        left: 0,
                        right: 0,
                        height: 100,
                        child: GestureDetector(
                          onTap: viewModel.toggleScrubbing,
                          child: Container(color: Colors.transparent),
                        ),
                      ),
                    if (state.isInitialized)
                      Positioned(
                        bottom: 80,
                        left: 20,
                        right: 20,
                        child: state.isScrubbing
                            ? Stack(
                                children: [
                                  ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: state.thumbnails.length,
                                    itemBuilder: (_, i) => Image.file(
                                      File(state.thumbnails[i]),
                                      width: (size.width - 40) /
                                          state.thumbnails.length,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    left: percent * (size.width - 40),
                                    top: 0,
                                    bottom: 0,
                                    child: GestureDetector(
                                      onHorizontalDragUpdate: (d) {
                                        final dx = d.localPosition.dx
                                            .clamp(0.0, size.width - 40);
                                        final newPct = dx / (size.width - 40);
                                        final newPos = dur * newPct;
                                        viewModel.seekTo(newPos);
                                      },
                                      child: Container(
                                          width: 4, color: Colors.white),
                                    ),
                                  ),
                                ],
                              )
                            : Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.6),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      GestureDetector(
                                        onTap: viewModel.togglePlayPause,
                                        child: Icon(
                                          state.isPlaying
                                              ? Icons.pause
                                              : Icons.play_arrow,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '${_format(pos)} / ${_format(dur)}',
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ),
                  ],
                ),
              ),

              // Bottom nav
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButtonWidget(
                        label: "Retake",
                        onPressed: () {
                          print('🔄 Retake button tapped');
                          _cleanupVideo();
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SolidButtonWidget(
                        label: "Submit",
                        onPressed: () {
                          widget.onVideoSubmit();
                          Navigator.of(context).pop();
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _cleanupVideo() {
    print('🧹 Cleaning up video resources...');

    // Don't access ref if widget is disposed
    if (_isDisposed) {
      print('⚠️ Widget already disposed, skipping cleanup');
      return;
    }

    try {
      final state = ref.read(videoPreviewProvider(widget.videoPath));
      final controller = state.controller;

      if (controller != null) {
        print('⏹️ Pausing video controller');
        controller.pause();
        // Don't dispose here as it will be done in the viewModel dispose
      }
    } catch (e) {
      print('⚠️ Error during video cleanup: $e');
    }
  }
}
