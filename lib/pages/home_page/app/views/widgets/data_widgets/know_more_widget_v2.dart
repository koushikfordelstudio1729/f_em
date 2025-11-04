import 'dart:async';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/youtube_video_popup_widget.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class KnowMoreWidgetV2 extends StatefulWidget {
  final KnowMoreEntity video;

  const KnowMoreWidgetV2({
    super.key,
    required this.video,
  });

  @override
  KnowMoreWidgetV2State createState() => KnowMoreWidgetV2State();
}

class KnowMoreWidgetV2State extends State<KnowMoreWidgetV2> {
  late YoutubePlayerController _controller;
  late StreamSubscription<YoutubePlayerValue> _subscription;
  bool _isVideoIdValid = true;
  bool _showThumbnail = true;
  String? _videoId;

  final dateFormat = DateFormat('MMM dd, yyyy');

  @override
  void initState() {
    super.initState();

    final videoUrl = widget.video.link;
    _videoId = _extractVideoId(videoUrl);

    if (_videoId != null) {
      // Use fromVideoId constructor to initialize the controller
      _controller = YoutubePlayerController.fromVideoId(
        videoId: _videoId!,
        params: const YoutubePlayerParams(
          showControls: false,
          showFullscreenButton: false,
        ),
      );
      _subscription = _controller.listen((value) {
        // When the player starts playing, hide the thumbnail
        if (value.playerState == PlayerState.playing && _showThumbnail) {
          setState(() {
            _showThumbnail = false;
          });
        }
      });
    } else {
      _isVideoIdValid = false;
    }
  }

  String? _extractVideoId(String url, {bool trimWhitespaces = true}) {
    if (!url.contains("http") && (url.length == 11)) return url;
    if (trimWhitespaces) url = url.trim();

    for (var exp in [
      RegExp(
          r"^https:\/\/(?:www\.|m\.)?youtube\.com\/watch\?v=([_\-a-zA-Z0-9]{11}).*$"),
      RegExp(
          r"^https:\/\/(?:music\.)?youtube\.com\/watch\?v=([_\-a-zA-Z0-9]{11}).*$"),
      RegExp(
          r"^https:\/\/(?:www\.|m\.)?youtube\.com\/shorts\/([_\-a-zA-Z0-9]{11}).*$"),
      RegExp(
          r"^https:\/\/(?:www\.|m\.)?youtube(?:-nocookie)?\.com\/embed\/([_\-a-zA-Z0-9]{11}).*$"),
      RegExp(r"^https:\/\/youtu\.be\/([_\-a-zA-Z0-9]{11}).*$")
    ]) {
      Match? match = exp.firstMatch(url);
      if (match != null && match.groupCount >= 1) return match.group(1);
    }
    return null;
  }

  @override
  void dispose() {
    if (_isVideoIdValid) {
      _subscription.cancel();
      _controller.close();
    }
    super.dispose();
  }

  void _openVideoInPopup() {
    if (_videoId == null) return;

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => YoutubeVideoPopupWidget(
        videoId: _videoId!,
        video: widget.video,
      ),
    ).then((_) {
      if (mounted) {
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Container(
        width: 335,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_isVideoIdValid && _videoId != null)
              Stack(
                alignment: Alignment.center,
                children: [
                  // Container for YouTube player or thumbnail
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: 335,
                      height: 149,
                      child: _showThumbnail
                          ? Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(
                                  'https://img.youtube.com/vi/$_videoId/hqdefault.jpg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.network(
                                      'https://img.youtube.com/vi/$_videoId/mqdefault.jpg',
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.network(
                                          'https://img.youtube.com/vi/$_videoId/sddefault.jpg',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey[300],
                                              child: const Center(
                                                child: Icon(
                                                    Icons.image_not_supported,
                                                    size: 40),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    );
                                  },
                                ),
                                Container(
                                  color: Colors.black.withOpacity(0.2),
                                ),
                              ],
                            )
                          : YoutubePlayer(
                              controller: _controller,
                            ),
                    ),
                  ),
                  // Play button or GestureDetector
                  GestureDetector(
                    onTap: _openVideoInPopup,
                    child: _showThumbnail
                        ? Image.asset(
                            AppImages.youtubeIcon,
                            width: 50,
                            height: 50,
                          )
                        : Container(
                            color: Colors.transparent,
                            width: 335,
                            height: 149,
                          ),
                  ),
                ],
              )
            else
              Container(
                width: 335,
                height: 149,
                color: Colors.grey[200],
                child: Center(
                  child: Text(
                    AppLocalizations.of(context)?.invalid_video_id ??
                        'Invalid video ID',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            B2Medium(
              text: widget.video.description,
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.knowMoreCalender,
                  width: 16,
                  height: 16,
                ),
                const SizedBox(width: 4),
                B4Regular(
                  //text: dateFormat.format(widget.video.date as DateTime),
                  text: widget.video.date,
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
