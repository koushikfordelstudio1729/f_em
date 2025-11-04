import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoPopupWidget extends StatefulWidget {
  final String videoId;
  final KnowMoreEntity video;

  const YoutubeVideoPopupWidget({
    super.key,
    required this.videoId,
    required this.video,
  });

  @override
  State<YoutubeVideoPopupWidget> createState() =>
      _YoutubeVideoPopupWidgetState();
}

class _YoutubeVideoPopupWidgetState extends State<YoutubeVideoPopupWidget> {
  late YoutubePlayerController controller;
  bool _isClosing = false;

  @override
  void initState() {
    super.initState();
    controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        hideControls: false,
        controlsVisibleAtStart: true,
      ),
    );
  }

  @override
  void dispose() {
    controller.pause(); // Pause before disposing
    controller.dispose();
    super.dispose();
  }

  void _handleClose() {
    if (_isClosing) return; // Prevent multiple close attempts

    _isClosing = true;
    try {
      controller.pause(); // Remove await since pause() is void

      if (!mounted) return;

      Future.delayed(const Duration(milliseconds: 100)).then((_) {
        if (mounted) {
          Navigator.of(context).pop();
        }
      });
    } catch (e) {
      print('Error closing video popup: $e');
    } finally {
      _isClosing = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleClose();
        }
      },
      child: OrientationBuilder(
        builder: (context, orientation) {
          bool isLandscape = orientation == Orientation.landscape;
          return Dialog(
            insetPadding: const EdgeInsets.all(8), // Padding for the dialog
            backgroundColor: Colors.transparent, // Transparent background
            child: Center(
              child: Container(
                width: isLandscape
                    ? MediaQuery.of(context).size.width
                    : 400, // Full width in landscape
                height: isLandscape
                    ? MediaQuery.of(context).size.height
                    : 640, // Full height in landscape
                decoration: BoxDecoration(
                  color: Colors.black, // Black background for the body
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    // Header with title and close button (Hidden in landscape mode)
                    if (!isLandscape)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 16),
                        decoration: const BoxDecoration(
                          color:
                              Colors.white, // White background for the header
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(8)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.video.description,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                                maxLines: 1,
                                overflow:
                                    TextOverflow.ellipsis, // Hide if overflowed
                              ),
                            ),
                            IconButton(
                              icon:
                                  const Icon(Icons.close, color: Colors.black),
                              onPressed: () => _handleClose(),
                            ),
                          ],
                        ),
                      ),
                    // Video player with black background (Fullscreen in landscape mode)
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: YoutubePlayer(
                          controller: controller,
                          showVideoProgressIndicator: true,
                          onReady: () {
                            controller.play();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
