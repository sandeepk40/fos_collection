part of "add_contact_bloc.dart";

sealed class AddContactEvent extends Equatable {
  const AddContactEvent();
}

final class OnVerifyEvent extends AddContactEvent {
  final List<ContactNumberEntity>? contactNumberList;

  OnVerifyEvent({this.contactNumberList});

  @override
  List<Object?> get props => [contactNumberList];
}

final class OnNumberUpdated extends AddContactEvent {
  final String? number;

  OnNumberUpdated({this.number});

  @override
  List<Object?> get props => [number];
}
