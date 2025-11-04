class BulkSignState {
  final bool isBulkSign;

  BulkSignState({
    this.isBulkSign= false,
  });

  BulkSignState copyWith({
    final isBulkSign,
  }){
    return BulkSignState(
      isBulkSign: isBulkSign ?? this.isBulkSign
    );
  }
}