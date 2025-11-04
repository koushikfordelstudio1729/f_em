import 'dart:ui';
import 'package:em_signer_flutter/commons/constants/placeholder_colors.dart';

class ParticipantColorManager {
  // Keep track of used color indices
  static final Set<int> _usedColorIndices = {};

  static final List<({Color background, Color border})> participantColors = [
    (
      background: PlaceholderColors.purple100,
      border: PlaceholderColors.purple600
    ),
    (
      background: PlaceholderColors.green100,
      border: PlaceholderColors.green600
    ),
    (background: PlaceholderColors.teal100, border: PlaceholderColors.teal600),
    (
      background: PlaceholderColors.pinkPurple100,
      border: PlaceholderColors.pinkPurple600
    ),
    (
      background: PlaceholderColors.bluePurple100,
      border: PlaceholderColors.bluePurple600
    ),
    (
      background: PlaceholderColors.orange100,
      border: PlaceholderColors.orange600
    ),
    (
      background: PlaceholderColors.yellow100,
      border: PlaceholderColors.yellow600
    ),
    (
      background: PlaceholderColors.mintGreen100,
      border: PlaceholderColors.mintGreen600
    ),
    (background: PlaceholderColors.tan100, border: PlaceholderColors.tan600),
    (
      background: PlaceholderColors.skyBlue100,
      border: PlaceholderColors.skyBlue600
    ),
    (background: PlaceholderColors.rose100, border: PlaceholderColors.rose600),
  ];

  // Get the next available color set
  static ({Color background, Color border}) getNextAvailableColorSet() {
    // Find the first unused color index
    int colorIndex = 0;
    while (_usedColorIndices.contains(colorIndex)) {
      colorIndex = (colorIndex + 1) % participantColors.length;
    }

    // Mark this color as used
    _usedColorIndices.add(colorIndex);

    return participantColors[colorIndex];
  }

  // Release a color set when a participant is removed
  static void releaseColorSet(
      {required Color background, required Color border}) {
    // Find the index of this color set
    for (int i = 0; i < participantColors.length; i++) {
      if (participantColors[i].background == background &&
          participantColors[i].border == border) {
        _usedColorIndices.remove(i);
        break;
      }
    }
  }

  // Reset all used colors (for when discarding the envelope)
  static void resetColors() {
    _usedColorIndices.clear();
  }

  // For backward compatibility
  static ({Color background, Color border}) getColorSetForIndex(int index) {
    return participantColors[index % participantColors.length];
  }
}
