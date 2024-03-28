part of "hpa_search_bloc.dart";

@immutable
abstract class HpaSearchState extends Equatable {}

enum HpaSearchStatus { loading, loaded, initial }

class HpaSearchDataState extends HpaSearchState {
  bool? noRecordFound;
  String? searchedHpaNumber;
  bool? loading;
  String? showMessage;
  AllocatedAccountEntity? allocatedAccountEntity;
  HpaSearchStatus hpaSearchStatus;
  final UserInfoEntity? userInfoEntity;

  HpaSearchDataState({
    this.noRecordFound,
    this.showMessage,
    this.searchedHpaNumber,
    this.allocatedAccountEntity,
    required this.hpaSearchStatus,
    this.userInfoEntity,
  });

  @override
  List<Object?> get props => [
        allocatedAccountEntity,
        noRecordFound,
        showMessage,
        searchedHpaNumber,
        userInfoEntity,
      ];
}
