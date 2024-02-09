part of "allocated_accounts_bloc.dart";

abstract class AllocatedAccountsEvent extends Equatable {
  const AllocatedAccountsEvent();

  @override
  List<Object> get props => [];
}

class LoadMoreAllocatedAccountsEvent extends AllocatedAccountsEvent {}

class GetAllocatedAccountsEvent extends AllocatedAccountsEvent {
  const GetAllocatedAccountsEvent({this.hpaNumbers = "", this.selectedFilter});
  final String hpaNumbers;
  final FilterType? selectedFilter;
}

class OnSearchWidgetTapEvent extends AllocatedAccountsEvent {
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

class OnSearchIconTapEvent extends AllocatedAccountsEvent {
  final String? searchText;
  const OnSearchIconTapEvent({this.searchText});
}

class UpdateDataOnApplyFilterEvent extends AllocatedAccountsEvent {
  final List<CategoryEntity> filterData;
  const UpdateDataOnApplyFilterEvent(this.filterData);

  @override
  List<Object> get props => [filterData];
}

class UpdateSelectedCollectionChipEvent extends AllocatedAccountsEvent {
  final SubCategoryEntity selectedCollectionChip;
  const UpdateSelectedCollectionChipEvent(this.selectedCollectionChip);

  @override
  List<Object> get props => [selectedCollectionChip];
}

class FilterRefreshEvent extends AllocatedAccountsEvent {}

class DecideOnlineCallEvent extends AllocatedAccountsEvent {
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  const DecideOnlineCallEvent(
      {required this.contactNumberEntity, required this.hpaNumber});

  @override
  List<Object> get props => [contactNumberEntity, hpaNumber];
}

class OnlineOfflineContactsCallEvent extends AllocatedAccountsEvent {
  final String selectedContactNumber;
  const OnlineOfflineContactsCallEvent({required this.selectedContactNumber});
  @override
  List<Object> get props => [selectedContactNumber];
}

class OnlineCallStatusEvent extends AllocatedAccountsEvent {
  final String callerId;
  const OnlineCallStatusEvent({required this.callerId});
  @override
  List<Object> get props => [callerId];
}
