import 'package:camera/camera.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/components/video_verification/video_recording_di.dart';
import 'package:em_signer_flutter/commons/components/video_verification/video_recording_state.dart';
import 'package:em_signer_flutter/commons/components/video_verification/video_recording_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VideoRecordingFlow extends ConsumerWidget {
  final VoidCallback onVideoSubmit;

  const VideoRecordingFlow({super.key, required this.onVideoSubmit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(videoRecordingProvider);
    final viewModel = ref.watch(videoRecordingProvider.notifier);

    if (state.showPermissionDialog) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        viewModel.requestPermissions();
      });
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Stack(
                children: [
                  _buildCameraView(state),
                  _buildRecordingTimer(state, viewModel),
                ],
              ),
            ),
            _buildBottomControls(state, viewModel, context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SvgPicture.asset(
                AppIcons.closeIcon,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraView(VideoRecordingState state) {
    return SizedBox.expand(
      child: _getCameraWidget(state),
    );
  }

  Widget _getCameraWidget(VideoRecordingState state) {
    if (state.showPermissionDialog) {
      return _buildPermissionDeniedWidget();
    }

    if (state.canUseCamera && !state.isInitializing) {
      return CameraPreview(state.controller!);
    }

    return _buildLoadingWidget();
  }

  Widget _buildPermissionDeniedWidget() {
    return Container(
      color: Colors.black,
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.camera_alt_outlined,
              color: Colors.white54,
              size: 64,
            ),
            SizedBox(height: 16),
            Text(
              'Camera permission required',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Container(
      color: Colors.black,
      child: const Center(
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildRecordingTimer(
      VideoRecordingState state, VideoRecordingViewModel viewModel) {
    if (!state.isRecording || state.stopwatch == null || !state.canUseCamera) {
      return const SizedBox.shrink();
    }

    return Positioned(
      top: 24,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            viewModel.formatDuration(state.stopwatch!.elapsed),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomControls(VideoRecordingState state,
      VideoRecordingViewModel viewModel, BuildContext context) {
    return Container(
      color: Colors.grey[100],
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFlipCameraButton(state, viewModel),
          _buildRecordButton(state, viewModel, context),
          const SizedBox(width: 32), // Spacer for symmetry
        ],
      ),
    );
  }

  Widget _buildFlipCameraButton(
      VideoRecordingState state, VideoRecordingViewModel viewModel) {
    final canToggle = state.cameras.length > 1 && !state.isInitializing;

    return GestureDetector(
      onTap: canToggle ? () => viewModel.toggleCamera() : null,
      child: Opacity(
        opacity: canToggle ? 1.0 : 0.5,
        child: SvgPicture.asset(
          AppIcons.flipCameraIcon,
          width: 32,
          height: 32,
          colorFilter: const ColorFilter.mode(
            Colors.black,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }

  Widget _buildRecordButton(VideoRecordingState state,
      VideoRecordingViewModel viewModel, BuildContext context) {
    final canRecord = state.canUseCamera && !state.isInitializing;

    return GestureDetector(
      onTap: canRecord
          ? () {
              state.isRecording
                  ? viewModel.stopRecording(context,
                      onVideoSubmit: onVideoSubmit)
                  : viewModel.startRecording();
            }
          : null,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Opacity(
          opacity: canRecord ? 1.0 : 0.5,
          child: Image.asset(
            state.isRecording && canRecord
                ? AppImages.stopRecord
                : AppImages.startRecord,
            width: 100,
            height: 100,
          ),
        ),
      ),
    );
  }
}
