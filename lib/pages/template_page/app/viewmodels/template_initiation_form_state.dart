class TemplateInitiationFormState {
  final String envelopeName;
  final String? referenceNumber;

  const TemplateInitiationFormState({
    this.envelopeName = '',
    this.referenceNumber,
  });

  TemplateInitiationFormState copyWith({
    String? envelopeName,
    String? referenceNumber,
  }) {
    return TemplateInitiationFormState(
      envelopeName: envelopeName ?? this.envelopeName,
      referenceNumber: referenceNumber ?? this.referenceNumber,
    );
  }
}
