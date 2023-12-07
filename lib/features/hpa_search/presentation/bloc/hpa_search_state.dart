part of 'hpa_search_bloc.dart';

@immutable
abstract class HpaSearchState extends Equatable {}

enum HpaSearchStatus{
  loading,
  loaded,
  intial
}

class HpaSearchDataState extends HpaSearchState {
  bool? noRecordFound;
  String? searchedHpaNumber;
  bool? loading;
  String? showMessage;
  HpaSearchAccountEntity? hpaSearchAccountEntity;
  HpaSearchStatus hpaSearchStatus;

  HpaSearchDataState(
      {this.noRecordFound,
      this.showMessage,
      this.searchedHpaNumber,
      this.hpaSearchAccountEntity,
      required this.hpaSearchStatus
      });

  @override
  List<Object?> get props =>
      [hpaSearchAccountEntity, noRecordFound, showMessage, searchedHpaNumber];
}
