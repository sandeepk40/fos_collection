import "dart:async";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:get_ip_address/get_ip_address.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/device_Info_helper.dart";
import "../../../../../core/utils/ticker.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/add_address/data/datasource/remote/add_address_api.dart";
import "../../../../common/add_address/data/model/add_address_response_model.dart";
import "../../../../common/add_address/data/repository_impl/add_address_repository_impl.dart";
import "../../../../common/add_address/domain/entities/add_address_entity.dart";
import "../../../../common/add_address/domain/entities/pin_code_address_entity.dart";
import "../../../../common/add_address/domain/repositories/add_address_repository.dart";
import "../../data/repository_imp/re_generate_otp_repository_impl.dart";
import "../../data/repository_imp/verify_otp_repository_impl.dart";
import "../../domain/entities/re_generate_otp_entity.dart";
import "../../domain/entities/verify_otp_entity.dart";
import "../../domain/repositories/re_generate_otp_repository.dart";
import "../../domain/repositories/verify_otp_repository.dart";

part "verify_otp_event.dart";

part "verify_otp_state.dart";

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpDataState> {
  int count = 0;
  final NetworkConnectivityInfo connectivityInfo;
  int _otpExpiryDuration = kOTPExpiryDuration; // in seconds, configurable
  int resendOptionTime = kOTPResendOptionTime; // in seconds, configurable
  int _maxAttempts = kOTPResendMaxLimit; // configurable
  int _attempts = 0;
  StreamSubscription<int>? tickerSubscription;
  final Ticker _ticker;
  final VerifyOtpRepository verifyOtpRepository;
  final RegenerateOtpRepository reGenerateOtpRepository;
  final AddAddressRepository? addAddressRepository;
  final AllocatedAccountSyncDBSource allocatedAccountSyncDBSource;
  final String otpExpired = "OTPEXPIRED";

  VerifyOtpBloc(
      {NetworkConnectivityInfo? connectivityInfo,
      VerifyOtpRepository? verifyOtpRepository,
      AddAddressRepository? addAddressRepository,
      RegenerateOtpRepository? reGenerateOtpRepository,
      AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource,
      Ticker? ticker})
      : connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo(),
        verifyOtpRepository = verifyOtpRepository ?? VerifyOtpRepositoryImpl(),
        addAddressRepository = addAddressRepository ??
            AddAddressRepositoryImpl(
                networkInfo: NetworkConnectivityInfo(),
                addAddressApi: AddAddressApi(CollectionNetworkClient().dio)),
        reGenerateOtpRepository =
            reGenerateOtpRepository ?? RegenerateOtpRepositoryImpl(),
        allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
            AllocatedAccountSyncDBSourceImpl(
                buildNumber: databaseSchemaVersion),
        _ticker = ticker ?? Ticker(),
        super(VerifyOtpDataState()) {
    on<OnOtpStartTimer>(_eventOnOtpStartTimer);
    on<OnResendOtp>(_eventOnRegenerateOp);
    on<TimerTicked>(_eventOnTicked);
    on<OnVerifyOtpForPrimaryNo>(_eventOnVerifyOtp);
  }

  Future<void> _eventOnOtpStartTimer(
      OnOtpStartTimer event, Emitter<VerifyOtpDataState> emit) async {
    await _startTimer(emit);
  }

  Future<void> _eventOnVerifyOtp(
      OnVerifyOtpForPrimaryNo event, Emitter<VerifyOtpDataState> emit) async {
    emit(state.copyWith(
        key: generateCounter(), isShowLoader: true, isApiCall: true));
    final result = await verifyOtpRepository.requestVerifyOtp(
        otp: event.pin,
        customerNumber: event.mobileNumber,
        ipAddress:
            await DeviceInfoHelper(ipAddress: IpAddress()).getIpAddress());
    if (result is Success<VerifyOtpEntity>) {
      if (result.data.status ?? false) {
        if (state.isPrimaryOtpVerified ?? false) {
          await _addContact(event.hpaNumber, event.mobileNumber, emit,
              event.primaryAddressEntity, event.contactNumberEntity);
        } else {
          emit(state.copyWith(
              key: generateCounter(),
              isPrimaryOtpVerified: true,
              isShowLoader: false,
              isApiCall: false,
              isOtpResend: false,
              alert: VerifyOtpAlert.OTPPrimaryVerified));
        }
      } else {
        if (result.data.message == otpExpired) {
          emit(state.copyWith(
              key: generateCounter(),
              isShowLoader: false,
              isApiCall: false,
              alert: VerifyOtpAlert.OTPExpired));
        } else {
          emit(state.copyWith(
              key: generateCounter(),
              isShowLoader: false,
              isApiCall: false,
              alert: VerifyOtpAlert.OTPPrimaryFailed));
        }
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          isApiCall: false,
          toastMessage: VerifyOtpToastMessage.failure));
    }
  }

  FutureOr<void> _startTimer(Emitter<VerifyOtpDataState> emit) async {
    tickerSubscription?.cancel();
    tickerSubscription = _ticker
        .tick(ticks: _otpExpiryDuration)
        .listen((duration) => add(TimerTicked()));
  }

  void _eventOnTicked(TimerTicked event, Emitter<VerifyOtpDataState> emit) {
    updateCountDownTimer(emit);
  }

  Future<void> updateCountDownTimer(Emitter<VerifyOtpDataState> emit) async {
    _otpExpiryDuration--;
    emit(state.copyWith(
      key: generateCounter(),
      isShowLoader: (state.isApiCall ?? false) ? true : false,
      otpExpiryDurationMinute: _otpExpiryDuration ~/ 60, // convert into min
      otpExpiryDurationSecond: _otpExpiryDuration % 60, // convert into sec
    ));

    if (_otpExpiryDuration == 0) {
      tickerSubscription?.cancel();
    } else if (_otpExpiryDuration == resendOptionTime) {
      emit(state.copyWith(
          key: generateCounter(), isOtpResend: true, isShowLoader: false));
    }
  }

  Future<void> _eventOnRegenerateOp(
      OnResendOtp event, Emitter<VerifyOtpDataState> emit) async {
    _attempts++;
    if (_attempts >= _maxAttempts) {
      tickerSubscription?.cancel();
      emit(state.copyWith(
          key: generateCounter(),
          alert: VerifyOtpAlert.maxOTPattempt,
          isApiCall: false));
    } else {
      _resetTimer(emit);
      await _generateOtp(event.mobileNumber, emit);
    }
  }

  FutureOr<void> _generateOtp(
      String? customerNumber, Emitter<VerifyOtpDataState> emit) async {
    emit(state.copyWith(
        key: generateCounter(), isShowLoader: true, isApiCall: true));
    final result = await reGenerateOtpRepository.requestReGenerateOtp(
        customerNumber: customerNumber,
        ipAddress:
            await DeviceInfoHelper(ipAddress: IpAddress()).getIpAddress());
    if (result is Success<RegenerateOtpEntity>) {
      emit(state.copyWith(
        key: generateCounter(),
        isApiCall: false,
        isShowLoader: false,
      ));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          isApiCall: false,
          toastMessage: VerifyOtpToastMessage.failure));
    }
  }

  FutureOr<void> _addContact(
    String hpaNumber,
    String? customerNumber,
    Emitter<VerifyOtpDataState> emit,
    AddressEntity? primaryAddressEnity,
    List<ContactNumberEntity> contactNumberEntity,
  ) async {
    AddAddressEntity addAddressEntity = AddAddressEntity();
    String addressType = kPermanentAddressType;
    PinCodeAddressEnity? pinCodeAddressEnity =
        addAddressRepository?.getAddressFromZipCode("135002" ?? "135002");
    addAddressEntity.addressLine1 = primaryAddressEnity?.addressLine1;
    addAddressEntity.addressLine2 = primaryAddressEnity?.addressLine2;
    addAddressEntity.addressLine3 = primaryAddressEnity?.addressLine3;
    addAddressEntity.pincode = "135002" ?? "135002";
    addAddressEntity.cityVillage =
        pinCodeAddressEnity?.cities?.first.subAddressValue ?? "";
    // addAddressEntity.cityVillageCode =
    //     pinCodeAddressEnity?.cities?.first.subAddressCode ?? "";
    addAddressEntity.cityVillageCode = "6071";
    addAddressEntity.taluka =
        pinCodeAddressEnity?.talukas?.first.subAddressValue ?? "";
    addAddressEntity.talukaCode =
        pinCodeAddressEnity?.talukas?.first.subAddressCode ?? "";
    addAddressEntity.district = pinCodeAddressEnity?.district;
    addAddressEntity.state = pinCodeAddressEnity?.state ?? "";

    Result<AddAddressResponseModel>? result =
        await addAddressRepository?.addContactNumberForHpa(
            hpaNumber: hpaNumber,
            phoneNumber: customerNumber ?? "",
            addAddressEntity: addAddressEntity,
            addressType: addressType,
            contactNumberEntity: contactNumberEntity);
    if (result is Success<AddAddressResponseModel>) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          isApiCall: false,
          alert: VerifyOtpAlert.success));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          isApiCall: false,
          toastMessage: VerifyOtpToastMessage.failure));
    }
  }

  void _resetTimer(Emitter<VerifyOtpDataState> emit) {
    tickerSubscription?.cancel();
    _otpExpiryDuration = kOTPExpiryDuration; // Reset timer duration
    _startTimer(emit);
  }

  int generateCounter() {
    count++;
    return count;
  }

  @override
  Future<void> close() {
    tickerSubscription?.cancel();
    return super.close();
  }
}
