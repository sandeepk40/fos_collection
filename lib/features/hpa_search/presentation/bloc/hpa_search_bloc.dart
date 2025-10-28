import "dart:async";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/utils/user_session_info.dart";
import "../../../../network/network_service.dart";
import "../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../common/services/data/respository_impl/battery_manager_impl.dart";
import "../../../common/services/domain/repository/battery_manager.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../sme/features/common/account/data/datasource/remote/sme_allocated_account_api.dart";
import "../../../sme/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../sme/features/common/account/domain/repositories/sme_allocated_accounts_repository.dart";
part "hpa_search_event.dart";
part "hpa_search_state.dart";

class HpaSearchBloc extends Bloc<HpaSearchEvent, HpaSearchDataState> {
  late AllocatedAccountsRepository allocatedAccountsRepository;
  late SmeAllocatedAccountsRepository smeAllocatedAccountsRepository;
  late NetworkConnectivityInfo connectivityInfo;

  final BatteryManager _batteryManager;
  int stateCounter = 0;

  HpaSearchBloc({
    NetworkConnectivityInfo? connectivityInfo,
    SmeAllocatedAccountsRepository? smeAllocatedAccountsRepository,
    AllocatedAccountsRepository? allocatedAccountsRepository,
    BatteryManager? batteryManager,
  })  : _batteryManager = batteryManager ?? BatteryManagerImpl(),
        super(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.initial)) {
    this.smeAllocatedAccountsRepository = smeAllocatedAccountsRepository ??
        SmeAllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            smeAllocatedAccountApi:
                SmeAllocatedAccountApi(CollectionNetworkClient().dio));
    this.allocatedAccountsRepository = allocatedAccountsRepository ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();

    on<HpaNumberSearchEvent>(_onSearchHpaNumber);
    on<OnCheckInternetEvent>(_getNetworkStatus);
    on<GetBatteryLevelHpaSearchEvent>(_getGetBatteryLevel);
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  Future<HpaSearchListener?> get _getBatteryStatusAlert async {
    BatteryLevelStatus batteryLevelStatus =
        await _batteryManager.getBatteryStatus;
    if (batteryLevelStatus == BatteryLevelStatus.warning) {
      return HpaSearchListener.lowBatteryLevelWarning;
    } else if (batteryLevelStatus == BatteryLevelStatus.danger) {
      return HpaSearchListener.lowBatteryLevelDanger;
    }
    return null;
  }

  FutureOr<void> _getGetBatteryLevel(GetBatteryLevelHpaSearchEvent event,
      Emitter<HpaSearchDataState> emit) async {
    HpaSearchListener? hpaSearchListener = await _getBatteryStatusAlert;
    emit(state.copyWith(
      stateCounter: uniqueStateCounter(),
      hpaSearchListener: hpaSearchListener,
    ));
  }

  FutureOr<void> _onSearchHpaNumber(
      HpaNumberSearchEvent event, Emitter<HpaSearchDataState> emit) async {
    final userInfoEntity = UserSessionInfo().userInfoEntity;

    event.allocatedAccountsReqEntity?.pageNumber = 1;
    event.allocatedAccountsReqEntity?.pageSize = kPageSize;
    if (event.navigationFrom == NavigationFrom.paymentBottomTab ||
        event.navigationFrom == NavigationFrom.ptpMomBottomTab) {
      event.allocatedAccountsReqEntity?.globalSearch = true;
    }

    if (userInfoEntity.verticalCode == UserType.ccc) {
      event.allocatedAccountsReqEntity?.globalSearch = false;
    }
    emit(HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.loading));

    if (event.navigationFrom == NavigationFrom.smePtpMomBottomTab) {
      await onSMESearchHpaNumber(event.allocatedAccountsReqEntity, emit);
      return;
    }

    final Result<AllocatedAccountDataEntity> result =
        await allocatedAccountsRepository
            .fetchAllocatedAccounts(event.allocatedAccountsReqEntity);

    if (result is Success<AllocatedAccountDataEntity>) {
      handleSearchSuccess(emit, result.data,
          event.allocatedAccountsReqEntity?.searchText ?? "", userInfoEntity);
    } else if (result is Fail) {
      handleSearchFailure(emit, result as Fail, userInfoEntity);
    }
  }

  FutureOr<void> onSMESearchHpaNumber(
      AllocatedAccountsReqEntity? allocatedAccountsReqEntity,
      Emitter<HpaSearchDataState> emit) async {
    final userInfoEntity = UserSessionInfo().userInfoEntity;
    allocatedAccountsReqEntity?.sapCode = userInfoEntity.empCode;
    final Result<AllocatedAccountDataEntity> result =
        await smeAllocatedAccountsRepository
            .fetchAllocatedAccounts(allocatedAccountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      handleSearchSuccess(emit, result.data,
          allocatedAccountsReqEntity?.searchText ?? "", userInfoEntity);
    } else if (result is Fail) {
      handleSearchFailure(emit, result as Fail, userInfoEntity);
    }
  }

  void handleSearchFailure(Emitter<HpaSearchDataState> emit, Fail failure,
      UserInfoEntity? userInfoEntity) {
    emit(HpaSearchDataState(
      hpaSearchStatus: HpaSearchStatus.loaded,
      noRecordFound: false,
      showMessage: failure.errorMessage,
      userInfoEntity: userInfoEntity,
    ));
  }

  void handleSearchSuccess(
      Emitter<HpaSearchDataState> emit,
      AllocatedAccountDataEntity accEntity,
      String searchedHpaNumber,
      UserInfoEntity? userInfoEntity) {
    if (accEntity.allocatedAccounts.isNotEmpty) {
      emit(HpaSearchDataState(
        hpaSearchStatus: HpaSearchStatus.loaded,
        noRecordFound: false,
        allocatedAccountEntity: accEntity.allocatedAccounts.first,
        userInfoEntity: userInfoEntity,
      ));
    } else {
      emit(HpaSearchDataState(
        hpaSearchStatus: HpaSearchStatus.loaded,
        noRecordFound: true,
        searchedHpaNumber: searchedHpaNumber,
        userInfoEntity: userInfoEntity,
      ));
    }
  }

  FutureOr<void> _getNetworkStatus(
      OnCheckInternetEvent event, Emitter<HpaSearchDataState> emit) async {
    await connectivityInfo.isConnected().then((value) {
      bool isOffline = !value;
      emit(HpaSearchDataState(
          hpaSearchStatus: HpaSearchStatus.isOffline, isOffline: isOffline));
    });
  }
}
