import 'package:flutter/material.dart';

enum eSignatureType {
  typed, // Font-based signature
  drawn, // Hand-drawn signature
  uploaded, // Uploaded image signature
  mySignatures, // Saved signature (mySignatures type)
}


class SignatureEntity {
  final String id;
  final String name;
  final eSignatureType type;
  final String? base64Data;
  final List<List<Offset>> points;
  final Color? color;
  final Size? size;
  final String? fontFamily;
  final bool isComplete;
  final String status; // 'creating', 'ready', 'error'
  final double? uploadProgress;

  const SignatureEntity({
    required this.id,
    required this.name,
    this.type = eSignatureType.typed,
    this.base64Data,
    this.points = const [],
    this.color = Colors.black,
    this.size,
    this.fontFamily,
    this.isComplete = false,
    this.status = 'creating',
    this.uploadProgress = 0.0,
  });

  SignatureEntity copyWith({
    String? id,
    String? name,
    eSignatureType? type,
    String? base64Data,
    List<List<Offset>>? points,
    Color? color,
    Size? size,
    String? fontFamily,
    bool? isComplete,
    String? status,
    double? uploadProgress,
  }) {
    return SignatureEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      base64Data: base64Data ?? this.base64Data,
      points: points ?? this.points,
      color: color ?? this.color,
      size: size ?? this.size,
      fontFamily: fontFamily ?? this.fontFamily,
      isComplete: isComplete ?? this.isComplete,
      status: status ?? this.status,
      uploadProgress: uploadProgress ?? this.uploadProgress,
    );
  }

  // Helper methods to check signature type
  bool get isTyped => type == eSignatureType.typed;
  bool get isDrawn => type == eSignatureType.drawn;
  bool get isUploaded => type == eSignatureType.uploaded;
  bool get isMySignature => type == eSignatureType.mySignatures;



  @override
  String toString() {
    return 'SignatureEntity(id: $id, name: $name, type: $type, status: $status, isComplete: $isComplete, uploadProgress: $uploadProgress)';
  }
}

class UploadedSignatureFile {
  final String name;
  final String path;
  final String id;
  final double progress;
  final String status;

  const UploadedSignatureFile({
    required this.name,
    required this.path,
    required this.id,
    this.progress = 0.0,
    this.status = 'uploading',
  });

  UploadedSignatureFile copyWith({
    String? name,
    String? path,
    String? id,
    double? progress,
    String? status,
  }) {
    return UploadedSignatureFile(
      name: name ?? this.name,
      path: path ?? this.path,
      id: id ?? this.id,
      progress: progress ?? this.progress,
      status: status ?? this.status,
    );
  }

  @override
  String toString() {
    return 'UploadedSignatureFile(name: $name, path: $path, id: $id, progress: $progress, status: $status)';
  }
}
