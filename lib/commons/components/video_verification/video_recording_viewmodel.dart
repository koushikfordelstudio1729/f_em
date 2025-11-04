import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:em_signer_flutter/commons/components/video_verification/widget/video_preview_screen.dart';
// import 'package:ffmpeg_kit_flutter_min_gpl/ffmpeg_kit.dart';
// import 'package:ffmpeg_kit_flutter_min_gpl/return_code.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'video_recording_state.dart';

class VideoRecordingViewModel extends StateNotifier<VideoRecordingState> {
  VideoRecordingViewModel() : super(VideoRecordingState.initial()) {
    checkPermissions();
  }

  Future<void> checkPermissions() async {
    final camPerm = await Permission.camera.status;
    final micPerm = await Permission.microphone.status;
    if (!camPerm.isGranted || !micPerm.isGranted) {
      state = state.copyWith(showPermissionDialog: true);
    } else {
      await _init();
    }
  }

  Future<void> requestPermissions() async {
    final camPerm = await Permission.camera.request();
    final micPerm = await Permission.microphone.request();

    if (camPerm.isGranted && micPerm.isGranted) {
      state = state.copyWith(showPermissionDialog: false);
      await _init();
    }
  }

  Future<void> _init() async {
    try {
      state = state.copyWith(isInitializing: true);

      final cameras = await availableCameras();
      final frontIndex = cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
      );
      final selected = frontIndex != -1 ? frontIndex : 0;

      state = state.copyWith(
        cameras: cameras,
        selectedCameraIdx: selected,
        isUsingFrontCamera: frontIndex != -1,
      );

      await _initController();

      state = state.copyWith(
        isReady: true,
        isInitializing: false,
      );
    } catch (e) {
      print('Camera initialization failed: $e');
      state = state.copyWith(
        isReady: false,
        isInitializing: false,
      );
    }
  }

  Future<void> _initController() async {
    try {
      final desc = state.cameras[state.selectedCameraIdx];

      await state.controller?.dispose();

      final controller = CameraController(desc, ResolutionPreset.high);
      await controller.initialize();

      if (controller.value.isInitialized) {
        state = state.copyWith(controller: controller);
      }
    } catch (e) {
      print('Controller initialization failed: $e');
      rethrow;
    }
  }

  Future<void> toggleCamera() async {
    if (state.cameras.length < 2 || state.isInitializing) {
      return;
    }

    print(
        '🔄 Toggle camera requested. Current recording: ${state.isRecording}');

    try {
      if (state.isRecording) {
        await _switchCameraDuringRecording();
      } else {
        await _switchCameraWhileNotRecording();
      }
    } catch (e) {
      print('❌ Error toggling camera: $e');
      state = state.copyWith(
        isReady: true,
        isInitializing: false,
      );
    }
  }

  Future<void> _switchCameraWhileNotRecording() async {
    print('🔄 Switching camera while not recording');

    state = state.copyWith(
      isInitializing: true,
      isReady: false,
    );

    final currentDirection =
        state.cameras[state.selectedCameraIdx].lensDirection;
    final targetDirection = currentDirection == CameraLensDirection.front
        ? CameraLensDirection.back
        : CameraLensDirection.front;

    final newIndex = state.cameras.indexWhere(
      (camera) => camera.lensDirection == targetDirection,
    );

    if (newIndex != -1) {
      final oldController = state.controller;

      state = state.copyWith(
        selectedCameraIdx: newIndex,
        isUsingFrontCamera: targetDirection == CameraLensDirection.front,
      );

      print(
          '📷 Switched to ${targetDirection == CameraLensDirection.front ? 'front' : 'back'} camera');

      await _initController();
      await oldController?.dispose();

      state = state.copyWith(
        isReady: true,
        isInitializing: false,
      );
    } else {
      state = state.copyWith(
        isReady: true,
        isInitializing: false,
      );
    }
  }

  Future<void> _switchCameraDuringRecording() async {
    print('🎥 Switching camera DURING recording');
    print(
        '📊 Current segments before switch: ${state.recordedSegments.length}');

    final wasRecording = state.isRecording;
    final currentStopwatch = state.stopwatch;

    try {
      // Stop current recording and save the segment
      if (state.controller!.value.isRecordingVideo) {
        print('⏹️ Stopping current recording to save segment');
        final videoFile = await state.controller!.stopVideoRecording();

        final file = File(videoFile.path);
        if (!file.existsSync() || file.lengthSync() == 0) {
          print('❌ Recorded segment is invalid: ${videoFile.path}');
          throw Exception('Invalid video segment recorded');
        }

        // Create video segment with metadata
        final segment = VideoSegment(
          filePath: videoFile.path,
          isFromFrontCamera: state.isUsingFrontCamera,
          segmentIndex: state.recordedSegments.length,
        );

        // ✅ PROPER STATE UPDATE: Create new list instead of modifying existing one
        final updatedSegments = List<VideoSegment>.from(state.recordedSegments)
          ..add(segment);

        state = state.copyWith(
          recordedSegments: updatedSegments,
          isInitializing: true,
          isRecording: false,
        );

        print('✅ Saved segment ${segment.segmentIndex}: ${videoFile.path}');
        print('📷 From ${state.isUsingFrontCamera ? 'front' : 'back'} camera');
        print('📊 Total segments now: ${state.recordedSegments.length}');
        print('📏 Segment size: ${file.lengthSync()} bytes');
      }

      final currentDirection =
          state.cameras[state.selectedCameraIdx].lensDirection;
      final targetDirection = currentDirection == CameraLensDirection.front
          ? CameraLensDirection.back
          : CameraLensDirection.front;

      final newIndex = state.cameras.indexWhere(
        (camera) => camera.lensDirection == targetDirection,
      );

      if (newIndex != -1) {
        final oldController = state.controller;

        state = state.copyWith(
          selectedCameraIdx: newIndex,
          isUsingFrontCamera: targetDirection == CameraLensDirection.front,
        );

        print(
            '🔄 Switching to ${targetDirection == CameraLensDirection.front ? 'front' : 'back'} camera');

        await _initController();
        await oldController?.dispose();

        if (wasRecording) {
          print('▶️ Resuming recording with new camera');
          // Start recording with new camera immediately
          await state.controller!.startVideoRecording();

          state = state.copyWith(
            isRecording: true,
            isReady: true,
            isInitializing: false,
            stopwatch: currentStopwatch, // Continue with same stopwatch
          );

          print('✅ Recording resumed successfully');
        } else {
          state = state.copyWith(
            isReady: true,
            isInitializing: false,
          );
        }
      }
    } catch (e) {
      print('❌ Error switching camera during recording: $e');
      state = state.copyWith(
        isReady: true,
        isInitializing: false,
        isRecording: wasRecording,
      );
    }
  }

  Future<void> startRecording() async {
    if (!state.canUseCamera || state.isInitializing) return;

    print('🎬 Starting new recording session');

    // Clear previous segments
    state = state.copyWith(recordedSegments: <VideoSegment>[]);
    print(
        '🗑️ Cleared previous segments. Current count: ${state.recordedSegments.length}');

    try {
      await state.controller!.startVideoRecording();
      final stopwatch = Stopwatch()..start();
      final ticker = Timer.periodic(
        const Duration(milliseconds: 100),
        (_) => state = state.copyWith(stopwatch: stopwatch),
      );

      state = state.copyWith(
        isRecording: true,
        stopwatch: stopwatch,
        ticker: ticker,
      );

      print('✅ Recording started successfully');
    } catch (e) {
      print('❌ Error starting recording: $e');
    }
  }

  Future<void> stopRecording(
    BuildContext context, {
    required VoidCallback onVideoSubmit,
  }) async {
    if (!state.isRecording || !state.canUseCamera) return;

    print('🛑 Stopping recording session');

    try {
      // Stop current recording and add final segment
      final videoFile = await state.controller!.stopVideoRecording();

      // Validate the final segment
      final file = File(videoFile.path);
      if (!file.existsSync() || file.lengthSync() == 0) {
        print('❌ Final segment is invalid: ${videoFile.path}');
        throw Exception('Invalid final video segment');
      }

      final finalSegment = VideoSegment(
        filePath: videoFile.path,
        isFromFrontCamera: state.isUsingFrontCamera,
        segmentIndex: state.recordedSegments.length,
      );

      // ✅ PROPER STATE UPDATE: Create new list with final segment
      final finalSegments = List<VideoSegment>.from(state.recordedSegments)
        ..add(finalSegment);

      state.stopwatch?.stop();
      state.ticker?.cancel();

      state = state.copyWith(
        isRecording: false,
        stopwatch: null,
        ticker: null,
        recordedSegments: finalSegments,
      );

      print('✅ Final segment added: ${finalSegment.filePath}');
      print('📷 From ${state.isUsingFrontCamera ? 'front' : 'back'} camera');
      print('📏 Final segment size: ${file.lengthSync()} bytes');
      print(
          '📊 Total segments for processing: ${state.recordedSegments.length}');

      // Log all segments for debugging
      for (int i = 0; i < state.recordedSegments.length; i++) {
        final segment = state.recordedSegments[i];
        final segmentFile = File(segment.filePath);
        final exists = segmentFile.existsSync();
        final size = exists ? segmentFile.lengthSync() : 0;
        print(
            '📹 Segment $i: ${segment.isFromFrontCamera ? 'Front' : 'Back'} camera - ${segment.filePath} (${exists ? '$size bytes' : 'MISSING'})');
      }

      // Process video segments based on count
      String finalVideoPath;

      if (state.recordedSegments.length > 1) {
        print('🔧 Multiple segments detected, starting concatenation process');

        // Show processing dialog
        if (context.mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const AlertDialog(
              content: Row(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(width: 16),
                  Text('Processing video...'),
                ],
              ),
            ),
          );
        }

        // For now, use the longest segment as fallback
        // TODO: Implement proper video concatenation using FFmpeg or similar
        finalVideoPath = await _handleMultipleSegments(state.recordedSegments);

        if (context.mounted) {
          Navigator.of(context).pop(); // Close processing dialog
        }
      } else {
        print('📹 Single segment detected, using as-is');
        // Single segment - use as is
        finalVideoPath = state.recordedSegments.first.filePath;
      }

      print('🎬 Final video path: $finalVideoPath');

      // Validate final video
      final finalFile = File(finalVideoPath);
      if (!finalFile.existsSync() || finalFile.lengthSync() == 0) {
        print('❌ Final video is invalid: $finalVideoPath');
        throw Exception('Final video processing failed');
      }

      // if (context.mounted) {
      //   Navigator.of(context).push(
      //     MaterialPageRoute(
      //       builder: (context) => SequentialVideoPlayer(
      //         videoPaths:
      //             state.recordedSegments.map((e) => e.filePath).toList(),
      //         onVideoSubmit: onVideoSubmit,
      //       ),
      //     ),
      //   );
      // }
      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => VideoPreviewScreen(
              videoPath: finalVideoPath,
              onVideoSubmit: onVideoSubmit,
            ),
          ),
        );
      }

      state = state.copyWith(recordedSegments: <VideoSegment>[]);
      print('🗑️ Segments cleared after processing');
    } catch (e) {
      print('❌ Error stopping recording: $e');

      // Show error dialog
      if (context.mounted) {
        Navigator.of(context).pop(); // Close any existing dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: const Text(
                'Failed to process video. Please try recording again.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }

      state = state.copyWith(
        isRecording: false,
        stopwatch: null,
        ticker: null,
      );
    }
  }

  Future<String> _handleMultipleSegments(List<VideoSegment> segments) async {
    try {
      // print(
      //     '🔧 Starting FFmpeg concatenation of ${segments.length} segments...');

      // final dir = await getTemporaryDirectory();
      // final timestamp = DateTime.now().millisecondsSinceEpoch;
      // final outputPath =
      //     path.join(dir.path, 'concatenated_video_$timestamp.mp4');
      // final listFilePath = path.join(dir.path, 'concat_list_$timestamp.txt');

      // // Create concat demuxer list file
      // final listFile = File(listFilePath);
      // final buffer = StringBuffer();

      // for (final segment in segments) {
      //   final file = File(segment.filePath);
      //   if (file.existsSync() && file.lengthSync() > 0) {
      //     // Escape single quotes and backslashes for FFmpeg
      //     final escapedPath =
      //         segment.filePath.replaceAll('\\', '\\\\').replaceAll("'", "\\'");
      //     buffer.writeln("file '$escapedPath'");
      //     print('📝 Added to concat list: ${segment.filePath}');
      //   } else {
      //     print('⚠️ Skipping invalid segment: ${segment.filePath}');
      //   }
      // }

      // await listFile.writeAsString(buffer.toString());
      // print('✅ Created concat list file: $listFilePath');

      // // Build FFmpeg command for concatenation
      // final command =
      //     '-f concat -safe 0 -i "$listFilePath" -c copy "$outputPath"';
      // print('🎬 Executing FFmpeg command: $command');

      // // Execute FFmpeg command
      // final session = await FFmpegKit.execute(command);
      // final returnCode = await session.getReturnCode();

      // if (ReturnCode.isSuccess(returnCode)) {
      //   final outputFile = File(outputPath);
      //   if (outputFile.existsSync() && outputFile.lengthSync() > 0) {
      //     print('✅ FFmpeg concatenation successful: $outputPath');
      //     print('📊 Output file size: ${outputFile.lengthSync()} bytes');

      //     // Clean up temporary files
      //     try {
      //       listFile.deleteSync();
      //       // Optionally clean up original segment files
      //       for (final segment in segments) {
      //         final file = File(segment.filePath);
      //         if (file.existsSync()) {
      //           file.deleteSync();
      //           print('🗑️ Cleaned up segment: ${segment.filePath}');
      //         }
      //       }
      //     } catch (e) {
      //       print('⚠️ Error cleaning up temporary files: $e');
      //     }

      //     return outputPath;
      //   } else {
      //     print('❌ FFmpeg output file is invalid');
      //     throw Exception('FFmpeg concatenation produced invalid output');
      //   }
      // } else {
      //   final logs = await session.getAllLogsAsString();
      //   print('❌ FFmpeg concatenation failed with return code: $returnCode');
      //   print('📋 FFmpeg logs: $logs');
      //   throw Exception('FFmpeg concatenation failed');
      // }
      return _getLongestValidSegment(segments);
    } catch (e) {
      print('❌ Error in FFmpeg concatenation: $e');
      // Fallback to longest segment
      return _getLongestValidSegment(segments);
    }
  }

  // Get the longest valid video segment as fallback
  String _getLongestValidSegment(List<VideoSegment> segments) {
    try {
      print(
          '🔍 Finding longest valid segment among ${segments.length} segments');

      VideoSegment? longestSegment;
      int longestSize = 0;

      for (final segment in segments) {
        final file = File(segment.filePath);
        if (file.existsSync()) {
          final size = file.lengthSync();
          print(
              '📏 Segment ${segment.segmentIndex}: $size bytes (${segment.isFromFrontCamera ? 'Front' : 'Back'} camera)');

          if (size > longestSize) {
            longestSize = size;
            longestSegment = segment;
          }
        } else {
          print('❌ Segment file not found: ${segment.filePath}');
        }
      }

      if (longestSegment != null) {
        print(
            '🏆 Longest segment selected: ${longestSegment.filePath} ($longestSize bytes, ${longestSegment.isFromFrontCamera ? 'Front' : 'Back'} camera)');
        return longestSegment.filePath;
      } else {
        print('❌ No valid segments found, using first segment as fallback');
        return segments.first.filePath;
      }
    } catch (e) {
      print('❌ Error finding longest segment: $e');
      return segments.first.filePath;
    }
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return '${twoDigits(duration.inMinutes)}:${twoDigits(duration.inSeconds % 60)}';
  }

  @override
  void dispose() {
    state.controller?.dispose();
    state.ticker?.cancel();
    state.stopwatch?.stop();
    super.dispose();
  }
}
