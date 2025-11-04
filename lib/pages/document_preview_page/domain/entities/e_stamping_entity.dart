import 'package:em_signer_flutter/commons/constants/enums.dart';

class EStampingEntity {
  final EStampingModes mode;
  final String? amount;
  final bool shouldCollectFromParticipant;
  final String? stateName;
  final int? denomination;

  const EStampingEntity({
    this.mode = EStampingModes.online,
    this.amount,
    this.shouldCollectFromParticipant = false,
    this.stateName,
    this.denomination,
  });

  EStampingEntity copyWith({
    EStampingModes? mode,
    String? amount,
    bool? shouldCollectFromParticipant,
    String? stateName,
    int? denomination,
  }) {
    return EStampingEntity(
      mode: mode ?? this.mode,
      amount: amount ?? this.amount,
      shouldCollectFromParticipant:
          shouldCollectFromParticipant ?? this.shouldCollectFromParticipant,
      stateName: stateName ?? this.stateName,
      denomination: denomination ?? this.denomination,
    );
  }

  @override
  String toString() {
    return 'EStampingEntity(mode: $mode, amount: $amount, shouldCollectFromParticipant: $shouldCollectFromParticipant,  stateName: $stateName, denomination: $denomination)';
  }
}
