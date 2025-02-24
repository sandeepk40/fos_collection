part of "add_contact_bloc.dart";

enum AddContactStatus {
  success,
  successWithoutOtp,
  failureWithoutOtp,
  popScreen,
  loading,
  none,
}

enum AddContactToastMessage { noInternet, failure, noRecordFound }

enum AddContactAlert {
  noValidNumber,
}

final class AddContactDataState extends Equatable {
  final AddContactEntity? data;
  final AddContactStatus? status;
  final int? key;
  final AddContactAlert? alert;
  final AddContactToastMessage? toastMessage;
  final bool? isShowLoader;
  final bool? isNumberDuplicate;
  final bool? isSearched;
  final bool isSaveWithoutOtp;
  final AddContactNumberOperations? addContactNumberOperations;

  const AddContactDataState({
    this.data,
    this.key,
    this.status,
    this.alert,
    this.toastMessage,
    this.isShowLoader,
    this.isNumberDuplicate,
    this.isSearched,
    this.addContactNumberOperations,
    this.isSaveWithoutOtp = false,
  });

  AddContactDataState copyWith({
    final AddContactStatus? status,
    final AddContactEntity? data,
    final int? key,
    final AddContactAlert? alert,
    final AddContactToastMessage? toastMessage,
    final bool? isShowLoader,
    final bool? isNumberDuplicate,
    final bool? isSearched,
    final bool? isSaveWithoutOtp,
    final AddContactNumberOperations? addContactNumberOperations,
  }) {
    return AddContactDataState(
      key: key ?? this.key,
      data: data ?? this.data,
      status: status,
      alert: alert,
      toastMessage: toastMessage,
      isShowLoader: isShowLoader ?? this.isShowLoader,
      isNumberDuplicate: isNumberDuplicate ?? this.isNumberDuplicate,
      isSearched: isSearched ?? this.isSearched,
      addContactNumberOperations: addContactNumberOperations ?? this.addContactNumberOperations,
      isSaveWithoutOtp: isSaveWithoutOtp ?? this.isSaveWithoutOtp,
    );
  }

  @override
  List<Object?> get props => [
        data,
        key,
        alert,
        toastMessage,
        status,
        isShowLoader,
        isNumberDuplicate,
        isSearched,
        isSaveWithoutOtp,
        addContactNumberOperations
      ];
}
