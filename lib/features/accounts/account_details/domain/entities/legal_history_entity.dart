class LegalHistoryEntity {
  bool? legalInitiated;

  LegalHistoryEntity({this.legalInitiated});

  LegalHistoryEntity copyWith({bool? legalInitiated}) {
    return LegalHistoryEntity(
        legalInitiated: legalInitiated ?? this.legalInitiated);
  }
}
