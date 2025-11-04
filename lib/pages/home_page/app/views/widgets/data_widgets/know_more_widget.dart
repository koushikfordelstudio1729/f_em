// import 'package:em_signer_flutter/pages/home_page/app/views/widgets/data_widgets/youtube_video_popup_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:intl/intl.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
// import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
// import 'package:em_signer_flutter/commons/constants/app_colors.dart';
// import 'package:em_signer_flutter/commons/constants/app_icons.dart';
// import 'package:em_signer_flutter/commons/constants/app_images.dart';
// import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// class KnowMoreWidget extends StatefulWidget {
//   final KnowMoreEntity video;

//   const KnowMoreWidget({
//     super.key,
//     required this.video,
//   });

//   @override
//   // ignore: library_private_types_in_public_api
//   _KnowMoreWidgetState createState() => _KnowMoreWidgetState();
// }

// class _KnowMoreWidgetState extends State<KnowMoreWidget> {
//   late YoutubePlayerController _controller;
//   bool _isVideoIdValid = true;
//   bool _showCustomPlayButton = true;

//   final dateFormat = DateFormat('MMM dd, yyyy');

//   @override
//   void initState() {
//     super.initState();

//     final videoUrl = widget.video.link;
//     final videoId = YoutubePlayer.convertUrlToId(videoUrl);

//     if (videoId != null) {
//       _controller = YoutubePlayerController(
//         initialVideoId: videoId,
//         flags: const YoutubePlayerFlags(
//             autoPlay: false,
//             mute: false,
//             hideControls: true,
//             controlsVisibleAtStart: false,
//             useHybridComposition: true),
//       );
//       _controller.addListener(_onControllerUpdate);
//     } else {
//       _isVideoIdValid = false;
//     }
//   }

//   void _onControllerUpdate() {
//     if (mounted) {
//       // Check if widget is still mounted
//       setState(() {
//         _showCustomPlayButton = !_controller.value.isPlaying;
//       });
//     }
//   }

//   @override
//   void dispose() {
//     if (_isVideoIdValid) {
//       _controller.removeListener(_onControllerUpdate); // Remove listener first
//       _controller.dispose();
//     }
//     super.dispose();
//   }

//   void _openVideoInPopup() {
//     final videoUrl = widget.video.link;
//     final videoId = YoutubePlayer.convertUrlToId(videoUrl);

//     if (videoId == null) return;

//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.landscapeLeft,
//       DeviceOrientation.landscapeRight,
//     ]);

//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (context) {
//         return YoutubeVideoPopupWidget(
//           videoId: videoId,
//           video: widget.video,
//         );
//       },
//     ).then((_) {
//       if (mounted) {
//         SystemChrome.setPreferredOrientations([
//           DeviceOrientation.portraitUp,
//         ]);
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ClipRect(
//       child: Container(
//         width: 335,
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (_isVideoIdValid)
//               Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: SizedBox(
//                       width: 335,
//                       height: 149,
//                       child: GestureDetector(
//                         onTap: _openVideoInPopup, // Open popup on tap
//                         child: YoutubePlayer(
//                           controller: _controller,
//                           showVideoProgressIndicator: true,
//                           onReady: () {
//                             print('Player is ready.');
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                   if (_showCustomPlayButton)
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: GestureDetector(
//                         onTap:
//                             _openVideoInPopup, // Open popup on play button tap
//                         child: Image.asset(
//                           AppImages.youtubeIcon,
//                           width: 50,
//                           height: 50,
//                         ),
//                       ),
//                     ),
//                 ],
//               )
//             else
//               Container(
//                 width: 335,
//                 height: 149,
//                 color: Colors.grey[200],
//                 child: Center(
//                   child: Text(
//                     AppLocalizations.of(context)?.invalid_video_id ??
//                         'Invalid video ID',
//                     style: const TextStyle(color: Colors.red),
//                   ),
//                 ),
//               ),
//             const SizedBox(height: 8),
//             B2Medium(
//               text: widget.video.description,
//               color: AppColors.brandNeutral900,
//             ),
//             const SizedBox(height: 4),
//             Row(
//               children: [
//                 SvgPicture.asset(
//                   AppIcons.knowMoreCalender,
//                   width: 16,
//                   height: 16,
//                 ),
//                 const SizedBox(width: 4),
//                 B4Regular(
//                   text: dateFormat.format(widget.video.date),
//                   color: AppColors.brandNeutral600,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
