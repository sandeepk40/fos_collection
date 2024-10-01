part of "disposition_history_bloc.dart";

enum DispositionHistoryStatus {
  initial,
  loading,
  dispositionHistorySuccess,
  allMomHistorySuccess,
  dispositionHistoryFailure,
  dispositionHistoryNotfound,
  noInternet,
  none,
}

final class DispositionHistoryDataState extends Equatable {
  const DispositionHistoryDataState(
      {this.dispositionHistoryStatus,
      this.key,
      this.dispositionHistoryEntity,
      this.dispositionHistory,
      this.hpaNumber = "",
      this.isSearched = false,
      this.errorMessage});

  final DispositionHistoryStatus? dispositionHistoryStatus;
  final Key? key;
  final String? errorMessage;
  final String hpaNumber;
  final bool isSearched;
  final List<DispositionHistoryEntity>? dispositionHistoryEntity;
  final List<DispositionHistoryEntity>? dispositionHistory;

  DispositionHistoryDataState copyWith(
      {Key? key,
      final DispositionHistoryStatus? dispositionHistoryStatus,
      final List<DispositionHistoryEntity>? dispositionHistoryEntity,
      final List<DispositionHistoryEntity>? dispositionHistory,
      final String? errorMessage,
      final bool? isSearched,
      final String? hpaNumber}) {
    return DispositionHistoryDataState(
      key: key ?? this.key,
      dispositionHistoryStatus:
          dispositionHistoryStatus ?? this.dispositionHistoryStatus,
      dispositionHistoryEntity:
          dispositionHistoryEntity ?? this.dispositionHistoryEntity,
      dispositionHistory: this.dispositionHistory,
      errorMessage: errorMessage ?? this.errorMessage,
      hpaNumber: hpaNumber ?? this.hpaNumber,
      isSearched: isSearched ?? this.isSearched,
    );
  }

  @override
  List<Object?> get props => [
        key,
        dispositionHistoryStatus,
        errorMessage,
        dispositionHistoryEntity,
        dispositionHistory,
        hpaNumber,
        isSearched
      ];
}
