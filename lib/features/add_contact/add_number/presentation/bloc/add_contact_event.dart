part of "add_contact_bloc.dart";

abstract class AddContactEvent extends Equatable {
  const AddContactEvent();
}

class OnVerifyEvent extends AddContactEvent {
  List<ContactNumberEntity>? contactNumberList;
  OnVerifyEvent({this.contactNumberList});

  @override
  List<Object?> get props => [contactNumberList];
}

class OnNumberUpdated extends AddContactEvent {
  String? number;
  OnNumberUpdated({this.number});

  @override
  List<Object?> get props => [number];
}

class OnHpaNumberSearchEvent extends AddContactEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;
  OnHpaNumberSearchEvent({this.allocatedAccountsReqEntity});

  @override
  List<Object?> get props => [allocatedAccountsReqEntity];
}
