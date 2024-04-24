part of "hpa_search_bloc.dart";

@immutable
abstract class HpaSearchState extends Equatable {}

enum HpaSearchStatus { loading, loaded, initial, isOffline }

enum HpaSearchListener {
  lowBatteryLevelWarning,
  lowBatteryLevelDanger,
}

class HpaSearchDataState extends HpaSearchState {
  final int? stateCounter;
  final bool? noRecordFound;
  final String? searchedHpaNumber;
  // final bool? loading;
  final String? showMessage;
  final AllocatedAccountEntity? allocatedAccountEntity;
  final HpaSearchStatus hpaSearchStatus;
  final UserInfoEntity? userInfoEntity;
  final HpaSearchListener? hpaSearchListener;
  bool? isOffline;

  HpaSearchDataState({
    this.stateCounter,
    this.noRecordFound,
    this.isOffline,
    this.showMessage,
    this.searchedHpaNumber,
    this.allocatedAccountEntity,
    required this.hpaSearchStatus,
    this.userInfoEntity,
    this.hpaSearchListener,
  });

  HpaSearchDataState copyWith({
    int? stateCounter,
    AllocatedAccountEntity? allocatedAccountEntity,
    String? showMessage,
    HpaSearchListener? hpaSearchListener,
  }) {
    return HpaSearchDataState(
      stateCounter: stateCounter ?? this.stateCounter,
      noRecordFound: noRecordFound,
      showMessage: showMessage ?? null,
      searchedHpaNumber: searchedHpaNumber,
      allocatedAccountEntity: allocatedAccountEntity ?? null,
      hpaSearchStatus: hpaSearchStatus,
      userInfoEntity: userInfoEntity,
      hpaSearchListener: hpaSearchListener ?? null,
    );
  }

  @override
  List<Object?> get props => [
        stateCounter,
        allocatedAccountEntity,
        noRecordFound,
        isOffline,
        showMessage,
        searchedHpaNumber,
        userInfoEntity,
        hpaSearchListener,
      ];
}
