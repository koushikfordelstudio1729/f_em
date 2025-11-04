import 'dart:async';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AttachmentFileEntity {
  AttachmentFileEntity({
    required this.platformFile,
    required this.id,
    this.progress = 0.0,
    this.status = 'uploading',
  });

  /// The underlying PlatformFile
  final PlatformFile platformFile;

  /// Unique identifier for tracking the upload
  final String id;

  /// Upload progress from 0.0 to 1.0
  final double progress;

  /// Current status of the upload (uploading, completed, error, etc)
  final String status;

  /// Convenience getter for file name
  String get name => platformFile.name;

  /// Convenience getter for file size
  int get size => platformFile.size;

  /// Convenience getter for file bytes
  Uint8List? get bytes => platformFile.bytes;

  /// Convenience getter for file stream
  Stream<List<int>>? get readStream => platformFile.readStream;

  /// Convenience getter for file identifier
  String? get identifier => platformFile.identifier;

  /// Convenience getter for file extension
  String? get extension => platformFile.extension;

  /// Safe getter for path that handles web platform
  String? get path {
    try {
      return platformFile.path;
    } catch (e) {
      return null; // Handle web platform where path throws error
    }
  }

  /// Create a copy with modified properties
  AttachmentFileEntity copyWith({
    PlatformFile? platformFile,
    String? id,
    double? progress,
    String? status,
  }) {
    return AttachmentFileEntity(
      platformFile: platformFile ?? this.platformFile,
      id: id ?? this.id,
      progress: progress ?? this.progress,
      status: status ?? this.status,
    );
  }

  /// Create from PlatformFile
  factory AttachmentFileEntity.fromPlatformFile(PlatformFile file, int workflowId) {
    return AttachmentFileEntity(
      platformFile: file,
      id: workflowId.toString(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AttachmentFileEntity &&
        other.platformFile == platformFile &&
        other.id == id &&
        other.progress == progress &&
        other.status == status;
  }

  @override
  int get hashCode {
    return platformFile.hashCode ^
        id.hashCode ^
        progress.hashCode ^
        status.hashCode;
  }

  @override
  String toString() {
    return 'FileUploadEntity(name: $name, path: $path, id: $id, progress: $progress, status: $status, size: $size)';
  }
}
