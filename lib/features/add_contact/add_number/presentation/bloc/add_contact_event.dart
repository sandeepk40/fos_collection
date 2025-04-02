part of "add_contact_bloc.dart";

sealed class AddContactEvent extends Equatable {
  const AddContactEvent();
}

final class OnVerifyEvent extends AddContactEvent {
  final String? mobileNumber;
  final String? hpaNumber;
  final AddressEntity? primaryAddressEntity;
  final List<ContactNumberEntity>? contactNumberList;

  OnVerifyEvent({
    this.contactNumberList,
    required this.mobileNumber,
    required this.hpaNumber,
    this.primaryAddressEntity,
  });

  @override
  List<Object?> get props => [
        contactNumberList,
        mobileNumber,
        hpaNumber,
        primaryAddressEntity,
      ];
}

final class OnNumberUpdated extends AddContactEvent {
  final String? number;

  OnNumberUpdated({this.number});

  @override
  List<Object?> get props => [number];
}

final class ToggleSaveWithouOtpEvent extends AddContactEvent {
  @override
  List<Object?> get props => [];
}
