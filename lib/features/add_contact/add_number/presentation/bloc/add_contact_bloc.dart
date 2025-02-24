import "dart:async";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../common/add_address/data/datasource/remote/add_address_api.dart";
import "../../../../common/add_address/data/repository_impl/add_address_repository_impl.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/add_address/domain/entities/pin_code_address_entity.dart";
import "../../../../common/add_address/domain/repositories/add_address_repository.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/add_address/domain/entities/add_address_entity.dart";
import "package:get_ip_address/get_ip_address.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/device_Info_helper.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/add_address/data/model/add_address_response_model.dart";
import "../../data/repository_imp/generate_otp_repository_impl.dart";
import "../../domain/entities/add_contact_entity.dart";
import "../../domain/entities/generate_otp_entity.dart";
import "../../domain/repositories/generate_otp_repository.dart";

part "add_contact_event.dart";

part "add_contact_state.dart";

class AddContactBloc extends Bloc<AddContactEvent, AddContactDataState> {
  int count = 0;

  final GenerateOtpRepository _generateOtpRepository;
  final AddAddressRepository? addAddressRepository;

  AddContactBloc({
    NetworkConnectivityInfo? connectivityInfo,
    GenerateOtpRepository? generateOtpRepository,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    AddAddressRepository? addAddressRepository,
  })  : _generateOtpRepository =
            generateOtpRepository ?? GenerateOtpRepositoryImpl(),
        addAddressRepository = addAddressRepository ??
            AddAddressRepositoryImpl(
                networkInfo: NetworkConnectivityInfo(),
                addAddressApi: AddAddressApi(CollectionNetworkClient().dio)),
        super(AddContactDataState(status: AddContactStatus.none)) {
    on<OnNumberUpdated>(_eventOnUpdateNumber);
    on<OnVerifyEvent>(_verifyContactEvent);
    on<ToggleSaveWithouOtpEvent>(_toggleSaveWithoutOtpFlag);
  }

  int generateCounter() {
    count++;
    return count;
  }

  FutureOr<void> _verifyContactEvent(
      OnVerifyEvent event, Emitter<AddContactDataState> emit) async {
    AddContactEntity data = state.data ?? AddContactEntity();
    bool isNumberDuplicate = isPhoneNumberDuplicate(
        data.mobileNumber ?? "", event.contactNumberList ?? []);
    var commonState = state.copyWith(data: data);
    if (!isNumberDuplicate) {
      bool hasMobileNumber =
          hasValidMobileNumber(event.contactNumberList ?? []);
      if (hasMobileNumber) {
        String? primaryMobileNumber =
            getPrimaryMobileNumber(event.contactNumberList ?? []);
        if (primaryMobileNumber != null) {
          data.primaryMobileNumber = primaryMobileNumber;
          if (state.isSaveWithoutOtp) {
            await _addContact(
              hpaNumber: event.hpaNumber ?? "",
              customerNumber: event.mobileNumber ?? "",
              emit: emit,
              primaryAddressEnity:
                  event.primaryAddressEntity ?? AddressEntity(),
              contactNumberEntity: event.contactNumberList ?? [],
              isUnverified: state.isSaveWithoutOtp,
              verify: false,
            );
          } else {
            await _generateOtp(primaryMobileNumber, emit);
          }
        }
      } else {
        emit(commonState.copyWith(
            key: generateCounter(),
            isShowLoader: false,
            alert: AddContactAlert.noValidNumber));
      }
    } else {
      emit(commonState.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          alert: AddContactAlert.noValidNumber,
          isNumberDuplicate: isNumberDuplicate));
    }
  }

  FutureOr<void> _eventOnUpdateNumber(
      OnNumberUpdated event, Emitter<AddContactDataState> emit) async {
    AddContactEntity data = state.data ?? AddContactEntity();
    data.mobileNumber = event.number;
    _checkVerifyValid(data);
    emit(state.copyWith(
      data: data,
      isNumberDuplicate: false,
      key: generateCounter(),
    ));
  }

  void _checkVerifyValid(AddContactEntity data) {
    bool isValid = true;
    if ((data.mobileNumber ?? "").isEmpty) {
      isValid = false;
    }
    if ((data.mobileNumber ?? "").length < 10) {
      isValid = false;
    }
    data.isSubmitEnabled = isValid;
  }

  bool isPhoneNumberDuplicate(
      String newPhoneNumber, List<ContactNumberEntity>? contactNumberList) {
    if ((contactNumberList ?? []).isEmpty) {
      // If the list is null, consider it as  duplicate
      return true;
    }

    // Check if the newPhoneNumber already exists in the contactNumberList
    return contactNumberList!
        .any((contact) => contact.phoneNumber == newPhoneNumber);
  }

  bool hasValidMobileNumber(List<ContactNumberEntity>? contactNumberList) {
    // Check if there is at least one valid mobile number in the list
    return contactNumberList!.any((contact) =>
        contact.contactTypeName().toLowerCase() == kMobileNumber.toLowerCase());
  }

  String? getPrimaryMobileNumber(List<ContactNumberEntity>? contactNumberList) {
    final mobileContact = contactNumberList?.firstWhere(
      (contact) =>
          contact.contactTypeName().toLowerCase() ==
          kMobileNumber.toLowerCase(),
    );
    return mobileContact?.phoneNumber ?? null;
  }

  FutureOr<void> _generateOtp(
      String? customerNumber, Emitter<AddContactDataState> emit) async {
    AddContactEntity data = state.data ?? AddContactEntity();
    emit(
        state.copyWith(key: generateCounter(), data: data, isShowLoader: true));
    final Result<GenerateOtpEntity> result =
        await _generateOtpRepository.requestGenerateOtp(
            customerNumber: customerNumber,
            ipAddress:
                await DeviceInfoHelper(ipAddress: IpAddress()).getIpAddress());
    if (result is Success<GenerateOtpEntity>) {
      emit(state.copyWith(
          key: generateCounter(),
          data: data,
          isShowLoader: false,
          status: AddContactStatus.success));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          data: data,
          isShowLoader: false,
          toastMessage: AddContactToastMessage.failure));
    }
  }

  void _toggleSaveWithoutOtpFlag(
      ToggleSaveWithouOtpEvent event, Emitter<AddContactDataState> emit) {
    emit(state.copyWith(isSaveWithoutOtp: !state.isSaveWithoutOtp));
  }

  String getContactTypeLabel(
      {required List<ContactNumberEntity> contactNumberEntity}) {
    try {
      String getLatestType = "";
      int number = 0;
      List<int> unverifiedId = [];
      List<ContactNumberEntity> unverifiedContactNumber = [];

      if (contactNumberEntity.isEmpty) {
        return kPrimaryNumber;
      }

      for (ContactNumberEntity value in contactNumberEntity) {
        if (value.id != null && value.isUnverified == true) {
          unverifiedContactNumber.add(value);
        }
      }

      if (unverifiedContactNumber.isEmpty) {
        return "$kMobileNumber 1";
      } else {
        for (ContactNumberEntity value in unverifiedContactNumber) {
          unverifiedId.add(value.id ?? 0);
        }
      }
      unverifiedId.sort();
      for (ContactNumberEntity value in unverifiedContactNumber) {
        if (value.id == unverifiedId.last) {
          if (value.type?.startsWith(kMobileNumber) == true) {
            getLatestType = value.type ?? "$kMobileNumber 1";
            number =
                int.parse(getLatestType.substring(getLatestType.length - 1));
            number++;
            return "$kMobileNumber $number";
          } else {
            return "$kMobileNumber 1";
          }
        }
      }
      return "$kMobileNumber 1";
    } catch (e) {
      return "$kMobileNumber 1";
    }
  }

  FutureOr<void> _addContact({
    required String hpaNumber,
    required String customerNumber,
    required Emitter<AddContactDataState> emit,
    required AddressEntity primaryAddressEnity,
    required List<ContactNumberEntity> contactNumberEntity,
    required bool isUnverified,
    required bool verify,
  }) async {
    AddContactEntity data = state.data ?? AddContactEntity();
    data.isSubmitEnabled = false;
    emit(
        state.copyWith(key: generateCounter(), data: data, isShowLoader: true));
    AddAddressEntity addAddressEntity = AddAddressEntity();
    String addressType = kPermanentAddressType;
    PinCodeAddressEnity? pinCodeAddressEnity = addAddressRepository
        ?.getAddressFromZipCode(primaryAddressEnity.zipCode ?? "");
    addAddressEntity.addressLine1 = primaryAddressEnity.addressLine1;
    addAddressEntity.addressLine2 = primaryAddressEnity.addressLine2;
    addAddressEntity.addressLine3 = primaryAddressEnity.addressLine3;
    addAddressEntity.pincode = primaryAddressEnity.zipCode ?? "";
    addAddressEntity.cityVillage = primaryAddressEnity.city ?? "";
    addAddressEntity.cityVillageCode =
        pinCodeAddressEnity?.cities?.first.subAddressCode ?? "";
    addAddressEntity.taluka =
        pinCodeAddressEnity?.talukas?.first.subAddressValue ?? "";
    addAddressEntity.talukaCode =
        pinCodeAddressEnity?.talukas?.first.subAddressCode ?? "";
    addAddressEntity.district = pinCodeAddressEnity?.district;
    addAddressEntity.state = pinCodeAddressEnity?.state ?? "";

    Result<AddAddressResponseModel>? result =
        await addAddressRepository?.addContactNumberForHpa(
            hpaNumber: hpaNumber,
            phoneNumber: customerNumber,
            addAddressEntity: addAddressEntity,
            addressType: addressType,
            contactNumberEntity: contactNumberEntity,
            isUnverified: isUnverified,
            verify: verify,
            contactType: getContactTypeLabel(contactNumberEntity: contactNumberEntity),
            addContactNumberOperations: AddContactNumberOperations.add);
    if (result is Success<AddAddressResponseModel>) {
      emit(state.copyWith(
        key: generateCounter(),
        isShowLoader: false,
        status: AddContactStatus.successWithoutOtp,
      ));
    } else if (result is Fail) {
      data.isSubmitEnabled = true;
      emit(state.copyWith(
        key: generateCounter(),
        data: data,
        isShowLoader: false,
        status: AddContactStatus.failureWithoutOtp,
      ));
    }
  }
}
