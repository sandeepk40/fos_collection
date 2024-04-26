import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/add_address_api.dart";
import "../../data/model/add_address_response_model.dart";
import "../../data/repository_impl/add_address_repository_impl.dart";
import "../../domain/entities/add_address_entity.dart";
import "../../domain/entities/add_address_enums.dart";
import "../../domain/entities/pin_code_address_entity.dart";
import "../../domain/repositories/add_address_repository.dart";

part 'add_address_event.dart';

part 'add_address_state.dart';

class AddAddressBloc extends Bloc<AddAddressEvent, AddAddressDataState> {
  final AddAddressRepository? addAddressRepository;

  int counter = 0;

  AddAddressBloc({AddAddressRepository? addAddressRepository})
      : addAddressRepository = addAddressRepository ??
            AddAddressRepositoryImpl(
                networkInfo: NetworkConnectivityInfo(),
                addAddressApi: AddAddressApi(CollectionNetworkClient().dio)),
        super(AddAddressDataState()) {
    on<IntialDataEvent>(_fetchIntialData);
    on<LocateFromMapEvent>(_locatefromMap);
    on<UpdateFieldDataEvent>(_updateFieldData);
    on<UpdatePinCodeEvent>(_updatePincode);
    on<SubmitButtonEvent>(_submitButton);
  }

  int uniqueStateCounter() {
    counter = counter + 1;
    return counter;
  }

  FutureOr<void> _submitButton(
      SubmitButtonEvent event, Emitter<AddAddressDataState> emit) async {
    emit(state.copyWith(
        addAddressStatus: AddAddressStatus.showloader,
        stateCounter: uniqueStateCounter()));
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    Result<AddAddressResponseModel>? result =
        await addAddressRepository?.addAddressForHpa(event.hpaNumber,
            event.phoneNumber, event.addressType, addAddressEntity);
    if (result is Success<AddAddressResponseModel>) {
      emit(state.copyWith(
        addAddressStatus: AddAddressStatus.addAdressSuccess,
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          addAddressStatus: AddAddressStatus.addAddressFailure,
          errorMessage: (result as Fail).errorMessage ?? ""));
    }
  }

  void updateAddressEntity(PinCodeAddressEnity? pinCodeAddressEnity) {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    addAddressEntity.cityVillage =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.cityVillage : "";
    addAddressEntity.cityVillageCode =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.cityVillageCode : "";
    addAddressEntity.state =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.state : "";
    addAddressEntity.stateCode =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.stateCode : "";
    addAddressEntity.district =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.district : "";
    addAddressEntity.districtCode =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.districtCode : "";
    addAddressEntity.taluka =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.taluka : "";
    addAddressEntity.talukaCode =
        pinCodeAddressEnity != null ? pinCodeAddressEnity.talukaCode : "";
  }

  FutureOr<void> _updatePincode(
      UpdatePinCodeEvent event, Emitter<AddAddressDataState> emit) async {
    if (!event.pinCodeError) {
      AddAddressEntity addAddressEntity =
          state.addAddressEntity ?? AddAddressEntity();
      addAddressEntity.pincode = event.pinCode;
      addAddressEntity.isPinCodeValid = false;
      if (event.pinCode.length < 3) {
        addAddressEntity.isPinCodeValid = null;
        updateAddressEntity(null);
        validateFields(emit);
      }
      if (event.isPinCodeSelected) {
        addAddressEntity.isPinCodeValid = true;
        PinCodeAddressEnity? pinCodeAddressEnity =
            addAddressRepository?.getAddressFromZipCode(event.pinCode);
        updateAddressEntity(pinCodeAddressEnity);
        validateFields(emit);
      }
    } else {
      AddAddressEntity addAddressEntity =
          state.addAddressEntity ?? AddAddressEntity();
      updateAddressEntity(null);
      addAddressEntity.isPinCodeValid = false;
      validateFields(emit);
    }
  }

  FutureOr<void> _locatefromMap(
      LocateFromMapEvent event, Emitter<AddAddressDataState> emit) async {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    addAddressEntity.addressLine1 = event.addressLine1;
    addAddressEntity.addressLine2 = event.addressLine2;
    addAddressEntity.addressLine3 = event.addressLine3;
    addAddressEntity.cityVillage = event.city;
    addAddressEntity.state = event.state;
    addAddressEntity.district = event.district;
    addAddressEntity.pincode = event.pinCode;
    addAddressEntity.isPinCodeValid = true;
    addAddressEntity.isSubmitEnabled = true;
    addAddressEntity.fullAddress = event.fullAddress;
    addAddressEntity.latitiude = event.latitude;
    addAddressEntity.longitude = event.longitude;
    addAddressEntity.taluka = "";
    addAddressEntity.talukaCode = "";
    addAddressEntity.cityVillageCode = "";
    addAddressEntity.stateCode = "";
    addAddressEntity.districtCode = "";
    emit(state.copyWith(
        addAddressStatus: AddAddressStatus.locateFromMap,
        isSubmitEnabled: true,
        isLocateAddressFromMap: true,
        addAddressEntity: addAddressEntity,
        stateCounter: uniqueStateCounter()));
  }

  FutureOr<void> _fetchIntialData(
      IntialDataEvent event, Emitter<AddAddressDataState> emit) async {}

  FutureOr<void> _updateFieldData(
      UpdateFieldDataEvent event, Emitter<AddAddressDataState> emit) async {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    switch (event.addAddressFields) {
      case AddAddressFields.addressLine1:
        addAddressEntity.addressLine1 = event.value;
        break;
      case AddAddressFields.addressLine2:
        addAddressEntity.addressLine2 = event.value;
        break;
      case AddAddressFields.addressLine3:
        addAddressEntity.addressLine3 = event.value;
        break;
      case AddAddressFields.cityVillage:
        addAddressEntity.cityVillage = event.value;
        break;
      case AddAddressFields.taluka:
        addAddressEntity.taluka = event.value;
        break;
      case AddAddressFields.district:
        addAddressEntity.district = event.value;
        break;
      case AddAddressFields.state:
        addAddressEntity.state = event.value;
        break;
    }
    validateFields(emit);
  }

  void validateFields(Emitter<AddAddressDataState> emit) {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    if ((addAddressEntity.addressLine1 ?? "").isEmpty) {
      addAddressEntity.isSubmitEnabled = false;
    } else if ((addAddressEntity.addressLine2 ?? "").isEmpty) {
      addAddressEntity.isSubmitEnabled = false;
    } else if ((!(addAddressEntity.isPinCodeValid ?? false))) {
      addAddressEntity.isSubmitEnabled = false;
    } else {
      addAddressEntity.isSubmitEnabled = true;
    }
    emit(state.copyWith(
        addAddressStatus: AddAddressStatus.none,
        addAddressEntity: addAddressEntity,
        stateCounter: uniqueStateCounter()));
  }

  Future<List<String>?> searchZipCode({required String searchString}) async {
    List<String>? zipCodes = addAddressRepository?.searchZipcode(searchString);
    return zipCodes;
  }
}
