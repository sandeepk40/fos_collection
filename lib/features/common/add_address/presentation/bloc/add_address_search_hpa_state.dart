part of 'add_address_search_hpa_bloc.dart';

@immutable
abstract class AddAddressSearchState {}

enum AddAddressSearchStatus { loading, loaded, initial }

class AddAddressSearchDataState extends AddAddressSearchState {
  bool? noRecordFound;
  String? searchedHpaNumber;
  bool? loading;
  String? showMessage;
  int? stateCounter;
  AllocatedAccountEntity? allocatedAccountEntity;
  AddAddressSearchStatus hpaSearchStatus;
  final UserInfoEntity? userInfoEntity;

  AddAddressSearchDataState({
    this.noRecordFound,
    this.showMessage,
    this.stateCounter,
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
        stateCounter,
      ];
}
