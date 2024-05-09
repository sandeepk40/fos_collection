import "dart:async";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:get_ip_address/get_ip_address.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/device_Info_helper.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../data/repository_imp/generate_otp_repository_impl.dart";
import "../../domain/entities/add_contact_entity.dart";
import "../../domain/entities/generate_otp_entity.dart";
import "../../domain/repositories/generate_otp_repository.dart";

part "add_contact_event.dart";

part "add_contact_state.dart";

class AddContactBloc extends Bloc<AddContactEvent, AddContactDataState> {
  int count = 0;
  final NetworkConnectivityInfo _connectivityInfo;
  final GenerateOtpRepository _generateOtpRepository;
  final AllocatedAccountsRepository _allocatedAccountsRepository;

  AddContactBloc(
      {NetworkConnectivityInfo? connectivityInfo,
      GenerateOtpRepository? generateOtpRepository,
      AllocatedAccountsRepository? allocatedAccountsRepository})
      : _connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo(),
        _generateOtpRepository =
            generateOtpRepository ?? GenerateOtpRepositoryImpl(),
        _allocatedAccountsRepository =
            allocatedAccountsRepository ?? AllocatedAccountsRepositoryImpl(),
        super(AddContactDataState(status: AddContactStatus.none)) {
    on<OnNumberUpdated>(_eventOnUpdateNumber);
    on<OnVerifyEvent>(_verifyContactEvent);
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
          await _generateOtp(primaryMobileNumber, emit);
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
    _checkVerifyValid();
    emit(state.copyWith(
      data: data,
      isNumberDuplicate: false,
      key: generateCounter(),
    ));
  }

  void _checkVerifyValid() {
    AddContactEntity data = state.data ?? AddContactEntity();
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
}
