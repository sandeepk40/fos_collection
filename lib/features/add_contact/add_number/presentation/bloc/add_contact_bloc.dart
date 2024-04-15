import "dart:async";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:get_ip_address/get_ip_address.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/ip_address.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../data/datasource/remote/generate_otp_api.dart";
import "../../data/repository_imp/generate_otp_repository_impl.dart";
import "../../domain/entities/add_contact_entity.dart";
import "../../domain/entities/generate_otp_entity.dart";
import "../../domain/repositories/generate_otp_repository.dart";
part "add_contact_event.dart";
part "add_contact_state.dart";

class AddContactBloc extends Bloc<AddContactEvent, AddContactDataState> {
  var data = AddContactEntity();
  int count = 0;
  late NetworkConnectivityInfo connectivityInfo;
  late GenerateOtpRepository generateOtpRepository;
  late AllocatedAccountsRepository allocatedAccountsRepository;

  AddContactBloc(
      {NetworkConnectivityInfo? connectivityInfo,
      GenerateOtpRepository? generateOtpRepository,
      AllocatedAccountsRepository? allocatedAccountsRepository})
      : super(AddContactDataState(status: AddContactStatus.none)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    this.generateOtpRepository = generateOtpRepository ??
        GenerateOtpRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            generateOtpApi: GenerateOtpApi(CollectionNetworkClient().dio));
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));

    on<OnNumberUpdated>(_updateNumber);
    on<OnVerifyEvent>(_verifyEvent);
    on<OnHpaNumberSearchEvent>(_onSearchHpaNumber);
  }

  FutureOr<void> _onSearchHpaNumber(
      OnHpaNumberSearchEvent event, Emitter<AddContactDataState> emit) async {
    event.allocatedAccountsReqEntity?.pageNumber = 1;
    event.allocatedAccountsReqEntity?.pageSize = kPageSize;
    emit(
        state.copyWith(key: generateCounter(), data: data, isShowLoader: true));
    final Result<AllocatedAccountDataEntity> result =
        await allocatedAccountsRepository
            .fetchAllocatedAccounts(event.allocatedAccountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      handleSearchSuccess(emit, result.data,
          event.allocatedAccountsReqEntity?.searchText ?? "");
    } else if (result is Fail) {
      handleSearchFailure(emit, result as Fail);
    }
  }

  void handleSearchFailure(Emitter<AddContactDataState> emit, Fail failure) {
    emit(state.copyWith(
        key: generateCounter(),
        data: data,
        isShowLoader: false,
        toastMessage: AddContactToastMessage.failure));
  }

  void handleSearchSuccess(Emitter<AddContactDataState> emit,
      AllocatedAccountDataEntity accEntity, String searchedHpaNumber) {
    data.searchedHpaNumber = searchedHpaNumber;
    if (accEntity.allocatedAccounts.isNotEmpty) {
      emit(state.copyWith(
          key: generateCounter(),
          data: data,
          isShowLoader: false,
          status: AddContactStatus.success));
    } else {
      emit(state.copyWith(
          key: generateCounter(),
          data: data,
          isShowLoader: false,
          toastMessage: AddContactToastMessage.noRecordFound));
      /*
      emit(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.loaded,
          noRecordFound: true,
          searchedHpaNumber: searchedHpaNumber));*/
    }
  }

  int generateCounter() {
    count++;
    return count;
  }

  FutureOr<void> _verifyEvent(
      OnVerifyEvent event, Emitter<AddContactDataState> emit) async {
    bool isNumberDuplicate = isPhoneNumberDuplicate(
        data.mobileNumber ?? "", event.contactNumberList ?? []);
    var commonState = state.copyWith(data: data);
    if (!isNumberDuplicate) {
      bool hasMobileNumber =
          hasValidMobileNumber(event.contactNumberList ?? []);
      if (hasMobileNumber) {
        await _generateOtp(data.mobileNumber, emit);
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

  FutureOr<void> _updateNumber(
      OnNumberUpdated event, Emitter<AddContactDataState> emit) async {
    data.mobileNumber = event.number;
    _checkVerifyValid();
    emit(state.copyWith(
      data: data,
      isNumberDuplicate: false,
      key: generateCounter(),
    ));
  }

  void _checkVerifyValid() {
    bool isValid = true;
    if ((data.mobileNumber ?? "").isEmpty) {
      isValid = false;
    }
    if ((data.mobileNumber ?? "").length < 10) {
      isValid = false;
    }
   /* if ((data.searchedHpaNumber ?? "").isEmpty) {
      isValid = false;
    }*/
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

  FutureOr<void> _generateOtp(
      String? customerNumber, Emitter<AddContactDataState> emit) async {
    emit(
        state.copyWith(key: generateCounter(), data: data, isShowLoader: true));
    final ipAddressProvider = IpAddressProviderImpl();
    final Result<GenerateOtpEntity> result =
        await generateOtpRepository.requestGenerateOtp(
            customerNumber: customerNumber,
            //  ipAddress: await GetIpAddress(ipAddressProvider).getCurrentIpAddress()
            ipAddress: await CommonUtils.getIpAddress());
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
