import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../../contact_address/domain/repositories/customer_contact_details_repository.dart";
import "../../data/datasource/remote/add_address_api.dart";
import "../../data/model/add_address_response_model.dart";
import "../../data/repository_impl/add_address_repository_impl.dart";
import "../../domain/entities/add_address_entity.dart";
import "../../domain/entities/add_address_enums.dart";
import "../../domain/entities/pin_code_address_entity.dart";
import "../../domain/entities/sub_address_code_value_entity.dart";
import "../../domain/repositories/add_address_repository.dart";

part 'add_address_event.dart';

part 'add_address_state.dart';

class AddAddressBloc extends Bloc<AddAddressEvent, AddAddressDataState> {
  final AddAddressRepository? addAddressRepository;

  int counter = 0;

  AddAddressBloc(
      {AddAddressRepository? addAddressRepository,
      CustomerContactDetailsRepository? customerContactDetailsRepository})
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
    on<UpdateCityEvent>(_updateCity);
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
        await addAddressRepository?.addAddressForHpa(
            hpaNumber: event.hpaNumber,
            isLocateFromMap: (state.isLocateAddressFromMap ?? false)
                ? addAddressEntity.isSameValues(
                    addAddressEntity, state.locateFromMapAddressEntity)
                : false,
            phoneNumber: event.phoneNumber,
            addressType: event.addressType,
            clusterId: event.clusterId,
            email: event.email,
            addAddressEntity: addAddressEntity);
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

  AddAddressEntity? _updateAddressEntityByPinCode(
      {PinCodeAddressEnity? pinCodeAddressEnity,
      AddAddressEntity? addAddressEntity}) {
    int citiesLength = pinCodeAddressEnity?.cities?.length ?? 0;
    if (citiesLength == 1) {
      addAddressEntity?.cityVillage =
          pinCodeAddressEnity?.cities?.first.subAddressValue ?? "";
      addAddressEntity?.cityVillageCode =
          pinCodeAddressEnity?.cities?.first.subAddressCode ?? "";
      addAddressEntity?.citiesObj = pinCodeAddressEnity?.cities;
      addAddressEntity?.cities =
          pinCodeAddressEnity?.cities?.map((e) => e.subAddressValue).toList();

      int talukaLength = pinCodeAddressEnity?.talukas?.length ?? 0;
      if (talukaLength == 1) {
        addAddressEntity?.taluka =
            pinCodeAddressEnity?.talukas?.first.subAddressValue ?? "";
        addAddressEntity?.talukaCode =
            pinCodeAddressEnity?.talukas?.first.subAddressCode ?? "";
        addAddressEntity?.talukasObj = pinCodeAddressEnity?.talukas;
        addAddressEntity?.talukas = pinCodeAddressEnity?.talukas
            ?.map((e) => e.subAddressValue)
            .toList();
      } else {
        addAddressEntity?.talukasObj = pinCodeAddressEnity?.talukas;
        addAddressEntity?.talukas = pinCodeAddressEnity?.talukas
            ?.map((e) => e.subAddressValue)
            .toList();
      }
      addAddressEntity?.state = pinCodeAddressEnity?.state ?? "";
      addAddressEntity?.stateCode = pinCodeAddressEnity?.stateCode ?? "";
      addAddressEntity?.district = pinCodeAddressEnity?.district ?? "";
      addAddressEntity?.districtCode = pinCodeAddressEnity?.districtCode ?? "";
    } else {
      addAddressEntity?.cityVillage = "";
      addAddressEntity?.cityVillageCode = "";
      addAddressEntity?.citiesObj = pinCodeAddressEnity?.cities;
      addAddressEntity?.cities =
          pinCodeAddressEnity?.cities?.map((e) => e.subAddressValue).toList();
      addAddressEntity?.state = "";
      addAddressEntity?.stateCode = "";
      addAddressEntity?.district = "";
      addAddressEntity?.districtCode = "";
      addAddressEntity?.taluka = "";
      addAddressEntity?.talukaCode = "";
      addAddressEntity?.talukasObj = [];
      addAddressEntity?.talukas = [];
    }
    return addAddressEntity;
  }

  FutureOr<void> _updateCity(
      UpdateCityEvent event, Emitter<AddAddressDataState> emit) async {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    addAddressEntity.cityVillage = event.cityName;
    List<SubAddressCodeValueEntity>? cityCode = addAddressEntity.citiesObj
            ?.where((element) => element.subAddressValue == event.cityName)
            .toList() ??
        [];
    addAddressEntity.cityVillageCode = cityCode.first.subAddressCode;
    PinCodeAddressEnity? pinCodeAddressEnity =
        addAddressRepository?.getAddressByCityCodePinCode(
            cityCode: cityCode.first.subAddressCode, pinCode: event.pinCode);
    updateAddressEntityByCityCodePinCode(pinCodeAddressEnity);
    validateFields(emit);
  }

  void updateAddressEntityByCityCodePinCode(
      PinCodeAddressEnity? pinCodeAddressEnity) {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    addAddressEntity.state = pinCodeAddressEnity?.state ?? "";
    addAddressEntity.stateCode = pinCodeAddressEnity?.stateCode ?? "";
    addAddressEntity.district = pinCodeAddressEnity?.district ?? "";
    addAddressEntity.districtCode = pinCodeAddressEnity?.districtCode ?? "";

    int talukaLength = pinCodeAddressEnity?.talukas?.length ?? 0;
    addAddressEntity.talukasObj = pinCodeAddressEnity?.talukas;
    addAddressEntity.talukas =
        pinCodeAddressEnity?.talukas?.map((e) => e.subAddressValue).toList();
    if (talukaLength == 1) {
      addAddressEntity.taluka =
          pinCodeAddressEnity?.talukas?.first.subAddressValue ?? "";
      addAddressEntity.talukaCode =
          pinCodeAddressEnity?.talukas?.first.subAddressCode ?? "";
    } else {
      addAddressEntity.taluka = "";
      addAddressEntity.talukaCode = "";
    }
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
        _updateAddressEntityByPinCode(addAddressEntity: addAddressEntity);
        validateFields(emit);
      }
      if (event.isPinCodeSelected) {
        addAddressEntity.isPinCodeValid = true;
        PinCodeAddressEnity? pinCodeAddressEnity =
            addAddressRepository?.getAddressFromZipCode(event.pinCode);
        _updateAddressEntityByPinCode(
            addAddressEntity: addAddressEntity,
            pinCodeAddressEnity: pinCodeAddressEnity);
        validateFields(emit);
      }
    } else {
      AddAddressEntity addAddressEntity =
          state.addAddressEntity ?? AddAddressEntity();
      _updateAddressEntityByPinCode(addAddressEntity: addAddressEntity);
      addAddressEntity.isPinCodeValid = false;
      validateFields(emit);
    }
  }

  FutureOr<void> _locatefromMap(
      LocateFromMapEvent event, Emitter<AddAddressDataState> emit) async {
    AddAddressEntity addAddressEntity =
        state.addAddressEntity ?? AddAddressEntity();
    PinCodeAddressEnity? pinCodeAddressEnity =
        addAddressRepository?.getAddressFromZipCode(event.pinCode);
    if (pinCodeAddressEnity != null) {
      addAddressEntity.addressLine1 = event.addressLine1;
      addAddressEntity.addressLine2 = event.addressLine2;
      addAddressEntity.addressLine3 = event.addressLine3;
      addAddressEntity.fullAddress = event.fullAddress;
      addAddressEntity.pincode = event.pinCode;
      addAddressEntity.isPinCodeValid = true;
      addAddressEntity.latitiude = event.latitude;
      addAddressEntity.longitude = event.longitude;
      _updateAddressEntityByPinCode(
          addAddressEntity: addAddressEntity,
          pinCodeAddressEnity: pinCodeAddressEnity);
      emit(state.copyWith(
          addAddressStatus: AddAddressStatus.locateFromMap,
          isSubmitEnabled: true,
          isLocateAddressFromMap: true,
          addAddressEntity: addAddressEntity,
          locateFromMapAddressEntity: addAddressEntity.copyWith(
              addressLine1: addAddressEntity.addressLine1,
              addressLine2: addAddressEntity.addressLine2,
              addressLine3: addAddressEntity.addressLine3,
              pincode: addAddressEntity.pincode,
              cityVillage: addAddressEntity.cityVillage,
              taluka: addAddressEntity.taluka,
              district: addAddressEntity.district,
              state: addAddressEntity.state),
          stateCounter: uniqueStateCounter()));
    } else {
      AddAddressEntity addAddressEntity =
          state.addAddressEntity ?? AddAddressEntity();
      addAddressEntity.addressLine1 = event.addressLine1;
      addAddressEntity.addressLine2 = event.addressLine2;
      addAddressEntity.addressLine3 = event.addressLine3;
      addAddressEntity.isPinCodeValid = false;
      addAddressEntity.pincode = event.pinCode;
      _updateAddressEntityByPinCode();
      emit(state.copyWith(
          addAddressStatus: AddAddressStatus.locateFromMap,
          isSubmitEnabled: false,
          isLocateAddressFromMap: true,
          addAddressEntity: addAddressEntity,
          stateCounter: uniqueStateCounter()));
    }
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
        List<SubAddressCodeValueEntity>? selectedTaluka = addAddressEntity
                .talukasObj
                ?.where((element) => element.subAddressValue == event.value)
                .toList() ??
            [];
        addAddressEntity.talukaCode = selectedTaluka.first.subAddressCode;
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
    } else if ((addAddressEntity.cityVillage ?? "").isEmpty) {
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
