part of "add_address_bloc.dart";

enum AddAddressStatus {
  initial,
  showloader,
  addAdressSuccess,
  addAddressFailure,
  noInternet,
  none,
  locateFromMap,
}

final class AddAddressDataState extends Equatable {
  const AddAddressDataState({
    this.addAddressStatus,
    this.key,
    this.errorMessage,
    this.stateCounter,
    this.addAddressEntity,
    this.locateFromMapAddressEntity,
    this.isLocateAddressFromMap,
  });

  final AddAddressStatus? addAddressStatus;
  final AddAddressEntity? addAddressEntity;
  final AddAddressEntity? locateFromMapAddressEntity;
  final Key? key;
  final String? errorMessage;
  final int? stateCounter;
  final bool? isLocateAddressFromMap;

  AddAddressDataState copyWith({
    Key? key,
    final AddAddressStatus? addAddressStatus,
    final String? errorMessage,
    final bool? isSubmitEnabled,
    final int? stateCounter,
    final bool? isLocateAddressFromMap,
    final AddAddressEntity? addAddressEntity,
    final AddAddressEntity? locateFromMapAddressEntity,
  }) {
    return AddAddressDataState(
      key: key ?? this.key,
      addAddressStatus: addAddressStatus ?? this.addAddressStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      addAddressEntity: addAddressEntity ?? this.addAddressEntity,
      locateFromMapAddressEntity:
          locateFromMapAddressEntity ?? this.locateFromMapAddressEntity,
      stateCounter: stateCounter ?? this.stateCounter,
      isLocateAddressFromMap:
          isLocateAddressFromMap ?? this.isLocateAddressFromMap,
    );
  }

  @override
  List<Object?> get props => [
        key,
        addAddressStatus,
        errorMessage,
        addAddressEntity,
        stateCounter,
        isLocateAddressFromMap,
        locateFromMapAddressEntity,
      ];
}
