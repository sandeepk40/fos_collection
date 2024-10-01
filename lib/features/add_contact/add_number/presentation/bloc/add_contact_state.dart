part of "add_contact_bloc.dart";

enum AddContactStatus {
  success,
  popScreen,
  loading,
  none,
}

enum AddContactToastMessage { noInternet, failure, noRecordFound }

enum AddContactAlert {
  noValidNumber,
}

final class AddContactDataState extends Equatable {
  AddContactDataState copyWith({
    final AddContactStatus? status,
    final AddContactEntity? data,
    final int? key,
    final AddContactAlert? alert,
    final AddContactToastMessage? toastMessage,
    final bool? isShowLoader,
    final bool? isNumberDuplicate,
    final bool? isSearched,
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
    );
  }

  final AddContactEntity? data;
  final AddContactStatus? status;
  final int? key;
  final AddContactAlert? alert;
  final AddContactToastMessage? toastMessage;
  final bool? isShowLoader;
  final bool? isNumberDuplicate;
  final bool? isSearched;

  const AddContactDataState({
    this.data,
    this.key,
    this.status,
    this.alert,
    this.toastMessage,
    this.isShowLoader,
    this.isNumberDuplicate,
    this.isSearched,
  });
  @override
  List<Object?> get props => [
        data,
        key,
        alert,
        toastMessage,
        status,
        isShowLoader,
        isNumberDuplicate,
        isSearched
      ];
}
