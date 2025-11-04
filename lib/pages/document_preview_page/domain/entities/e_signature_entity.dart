import 'package:flutter/material.dart';

class ESignatureEntity {
  final String id;
  final List<List<Offset>> points;
  final Color color;
  final bool isComplete;
  final Size size;
  final String name;

  const ESignatureEntity({
    this.id = '',
    this.points = const [],
    this.color = Colors.black,
    this.isComplete = false,
    this.size = const Size(120, 40),
    this.name = '',
  });

  ESignatureEntity copyWith({
    String? id,
    List<List<Offset>>? points,
    Color? color,
    bool? isComplete,
    Size? size,
    String? name,
  }) {
    return ESignatureEntity(
      id: id ?? this.id,
      points: points ?? this.points,
      color: color ?? this.color,
      isComplete: isComplete ?? this.isComplete,
      size: size ?? this.size,
      name: name ?? this.name,
    );
  }

  @override
  String toString() {
    return 'ESignatureEntity(id: $id, points: ${points.length} strokes, color: $color, isComplete: $isComplete, size: $size, name: $name)';
  }
}
