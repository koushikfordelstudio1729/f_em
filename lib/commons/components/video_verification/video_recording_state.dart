import 'dart:async';
import 'package:camera/camera.dart';

class VideoRecordingState {
  final List<CameraDescription> cameras;
  final int selectedCameraIdx;
  final CameraController? controller;
  final bool isRecording;
  final bool showPermissionDialog;
  final bool isReady;
  final Stopwatch? stopwatch;
  final Timer? ticker;
  final String? filePath;
  final bool isUsingFrontCamera;
  final bool isInitializing;
  final List<VideoSegment> recordedSegments;

  VideoRecordingState({
    required this.cameras,
    required this.selectedCameraIdx,
    required this.controller,
    required this.isRecording,
    required this.showPermissionDialog,
    required this.isReady,
    required this.stopwatch,
    required this.ticker,
    required this.filePath,
    required this.isUsingFrontCamera,
    required this.isInitializing,
    required this.recordedSegments,
  });

  factory VideoRecordingState.initial() => VideoRecordingState(
        cameras: [],
        selectedCameraIdx: 0,
        controller: null,
        isRecording: false,
        showPermissionDialog: false,
        isReady: false,
        stopwatch: null,
        ticker: null,
        filePath: null,
        isUsingFrontCamera: true,
        isInitializing: false,
        recordedSegments: [],
      );

  VideoRecordingState copyWith({
    List<CameraDescription>? cameras,
    int? selectedCameraIdx,
    CameraController? controller,
    bool? isRecording,
    bool? showPermissionDialog,
    bool? isReady,
    Stopwatch? stopwatch,
    Timer? ticker,
    String? filePath,
    bool? isUsingFrontCamera,
    bool? isInitializing,
    List<VideoSegment>? recordedSegments,
  }) {
    return VideoRecordingState(
      cameras: cameras ?? this.cameras,
      selectedCameraIdx: selectedCameraIdx ?? this.selectedCameraIdx,
      controller: controller ?? this.controller,
      isRecording: isRecording ?? this.isRecording,
      showPermissionDialog: showPermissionDialog ?? this.showPermissionDialog,
      isReady: isReady ?? this.isReady,
      stopwatch: stopwatch ?? this.stopwatch,
      ticker: ticker ?? this.ticker,
      filePath: filePath ?? this.filePath,
      isUsingFrontCamera: isUsingFrontCamera ?? this.isUsingFrontCamera,
      isInitializing: isInitializing ?? this.isInitializing,
      recordedSegments: recordedSegments ?? this.recordedSegments,
    );
  }

  bool get canUseCamera =>
      controller != null &&
      controller!.value.isInitialized &&
      isReady &&
      !isInitializing;
}

// Video segment model
class VideoSegment {
  final String filePath;
  final bool isFromFrontCamera;
  final int segmentIndex;

  VideoSegment({
    required this.filePath,
    required this.isFromFrontCamera,
    required this.segmentIndex,
  });

  @override
  String toString() {
    return 'VideoSegment(index: $segmentIndex, front: $isFromFrontCamera, path: $filePath)';
  }
}
