import "dart:async";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:get_ip_address/get_ip_address.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/device_Info_helper.dart";
import "../../../../../core/utils/ticker.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/add_contact_api.dart";
import "../../data/datasource/remote/re_generate_otp_api.dart";
import "../../data/datasource/remote/verify_otp_api.dart";
import "../../data/repository_imp/add_contact_repository_impl.dart";
import "../../data/repository_imp/re_generate_otp_repository_impl.dart";
import "../../data/repository_imp/verify_otp_repository_impl.dart";
import "../../domain/entities/re_generate_otp_entity.dart";
import "../../domain/entities/verify_otp_entity.dart";
import "../../domain/repositories/add_contact_repository.dart";
import "../../domain/repositories/re_generate_otp_repository.dart";
import "../../domain/repositories/verify_otp_repository.dart";
part "verify_otp_event.dart";
part "verify_otp_state.dart";

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpDataState> {
  int count = 0;
  late NetworkConnectivityInfo connectivityInfo;
  int _otpExpiryDuration = kOTPExpiryDuration; // in seconds, configurable
  int resendOptionTime = kOTPResendOptionTime; // in seconds, configurable
  int _maxAttempts = kOTPResendMaxLimit; // configurable
  int _attempts = 0;
  StreamSubscription<int>? tickerSubscription;
  late Ticker _ticker;
  late VerifyOtpRepository verifyOtpRepository;
  late RegenerateOtpRepository reGenerateOtpRepository;
  late AddContactRepository addContactRepository;
  late AllocatedAccountSyncDBSource allocatedAccountSyncDBSource;
  final String otpExpired = "OTPEXPIRED";

  VerifyOtpBloc(
      {NetworkConnectivityInfo? connectivityInfo,
      VerifyOtpRepository? verifyOtpRepository,
      RegenerateOtpRepository? reGenerateOtpRepository,
      AddContactRepository? addContactRepository,
      AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource,
      Ticker? ticker})
      : super(VerifyOtpDataState()) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    this.verifyOtpRepository = verifyOtpRepository ??
        VerifyOtpRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            verifyOtpApi: VerifyOtpApi(CollectionNetworkClient().dio));
    this.reGenerateOtpRepository = reGenerateOtpRepository ??
        RegenerateOtpRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            reGenerateOtpApi: RegenerateOtpApi(CollectionNetworkClient().dio));
    this.addContactRepository = addContactRepository ??
        AddContactRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            addContactApi: AddContactApi(CollectionNetworkClient().dio));
    this.allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
    _ticker = ticker ?? Ticker();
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
    _resetTimer(emit);
    emit(state.copyWith(key: generateCounter(), isShowLoader: true));
    final result = await verifyOtpRepository.requestVerifyOtp(
        otp: event.pin,
        customerNumber: event.mobileNumber,
        ipAddress:
            await DeviceInfoHelper(ipAddress: IpAddress()).getIpAddress());
    if (result is Success<VerifyOtpEntity>) {
      if (result.data.status ?? false) {
        if (state.isPrimaryOtpVerified ?? false) {
          emit(state.copyWith(
              key: generateCounter(),
              isShowLoader: false,
              alert: VerifyOtpAlert.success));
          // Add number logic is pending due to api has some issues.
          // _addContact(event.mobileNumber,emit);
          // await _insertNewNumberInDb(emit);
        } else {
          emit(state.copyWith(
              key: generateCounter(),
              isPrimaryOtpVerified: true,
              isShowLoader: false,
              alert: VerifyOtpAlert.OTPPrimaryVerified));
        }
      } else {
        if (result.data.message == otpExpired) {
          emit(state.copyWith(
              key: generateCounter(),
              isShowLoader: false,
              alert: VerifyOtpAlert.OTPExpired));
        } else {
          emit(state.copyWith(
              key: generateCounter(),
              isShowLoader: false,
              alert: VerifyOtpAlert.OTPPrimaryFailed));
        }
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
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
      isShowLoader: false,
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
          key: generateCounter(), alert: VerifyOtpAlert.maxOTPattempt));
    } else {
      _resetTimer(emit);
      _generateOtp(event.mobileNumber, emit);
    }
  }

  FutureOr<void> _generateOtp(
      String? customerNumber, Emitter<VerifyOtpDataState> emit) async {
    emit(state.copyWith(key: generateCounter(), isShowLoader: true));
    final result = await reGenerateOtpRepository.requestReGenerateOtp(
        customerNumber: customerNumber,
        ipAddress:
            await DeviceInfoHelper(ipAddress: IpAddress()).getIpAddress());
    if (result is Success<RegenerateOtpEntity>) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          toastMessage: VerifyOtpToastMessage.failure));
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          toastMessage: VerifyOtpToastMessage.failure));
    }
  }

  FutureOr<void> _addContact(
      String? customerNumber, Emitter<VerifyOtpDataState> emit) async {
    AllocatedAccountDB? allocatedAccountDB =
        allocatedAccountSyncDBSource.findAllocatedAccount("8938648");
    if (allocatedAccountDB != null) {
      var contactAddressDBList =
          allocatedAccountDB.contactAddressDBList.toList();
      if (contactAddressDBList.isNotEmpty) {
        String? state = contactAddressDBList.first.state;
        String? city = contactAddressDBList.first.city;
        String? addressLine1 = contactAddressDBList.first.addressLine1;
        String? addressLine2 = contactAddressDBList.first.addressLine2;
        String? addressLine3 = contactAddressDBList.first.addressLine3;
        String? primaryBorrowerAddressType =
            contactAddressDBList.first.primaryBorrowerAddressType;
      }
    }

    final result = await addContactRepository.requestAddContact(
        customerNumber: customerNumber);
    if (result is Success<RegenerateOtpEntity>) {
      await _insertNewNumberInDb(emit);
    } else if (result is Fail) {
      emit(state.copyWith(
          key: generateCounter(),
          isShowLoader: false,
          toastMessage: VerifyOtpToastMessage.failure));
    }
  }

  void _resetTimer(Emitter<VerifyOtpDataState> emit) {
    tickerSubscription?.cancel();
    _otpExpiryDuration = kOTPExpiryDuration; // Reset timer duration
    _startTimer(emit);
  }

  // logic is used when addconatct api worked
  Future<void> _insertNewNumberInDb(Emitter<VerifyOtpDataState> emit) async {
    // db insert logic
    AllocatedAccountDB? allocatedAccountDB =
        allocatedAccountSyncDBSource.findAllocatedAccount("8938648");
    if (allocatedAccountDB != null) {
      ContactNumberListDB contactNumberListDB = ContactNumberListDB(ObjectId(),
          contactNumber: "8368771986",
          primaryBorrowerContactNumberType: "ALTERNATEMOBILENO",
          invalidContactNumber: false,
          isMobileNo: true);
      if (await allocatedAccountSyncDBSource.addContactNumber(
          allocatedAccount: allocatedAccountDB,
          contactNumberListDB: contactNumberListDB)) {
        emit(state.copyWith(
            key: generateCounter(),
            isShowLoader: false,
            alert: VerifyOtpAlert.success));
      }
    }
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
