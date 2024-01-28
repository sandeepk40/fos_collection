import "dart:async";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/user/user_info_data_db_source_impl.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/allocated_accountsync_repository_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../data_sync/inbound/domain/repository/allocated_accountsync_manager.dart";
import "../../../data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../data_sync/outbound/domain/repository/Isolate_outbound_sync_manager.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../../../notifications/data/repository_impl/notifications_repository_impl.dart";
import "../../../notifications/domain/repositories/notifications_repository.dart";

part "collection_dashboard_event.dart";

part "collection_dashboard_state.dart";

class CollectionDashboardBloc
    extends Bloc<CollectionDashboardEvent, CollectionDashboardDataState> {
  late AllocatedAccountSyncManager accountSyncManager;
  late NetworkConnectivityInfo connectivityInfo;
  late PTPMOMMasterDataRepository ptpmomMasterDataRepository;
  late NotificationsRepository notificationsRepository;

  CollectionDashboardBloc(
      {NetworkConnectivityInfo? connectivityInfo,
      AllocatedAccountSyncManager? accountSyncManager,
      PTPMOMMasterDataRepository? ptpmomMasterDataRepository,
      NotificationsRepository? notificationsRepository})
      : super(const CollectionDashboardDataState(
            tabIndex: 0, status: CollectionDashboardStatus.intial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    this.accountSyncManager = accountSyncManager ??
        AllocatedAccountSyncManagerImpl(
          accountSyncRepository: AllocatedAccountSyncRepositoryImpl(),
          userInfoRepository: UserInfoRepositoryImpl(),
          storage: Storage.localManager,
          allocatedAccountSyncDBSource: AllocatedAccountSyncDBSourceImpl(
              buildNumber: databaseSchemaVersion),
        );
    this.ptpmomMasterDataRepository = ptpmomMasterDataRepository ??
        PTPMOMMasterDataRepositoryImpl(
            dataSource: PTPMOMMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.notificationsRepository = notificationsRepository ??
        NotificationsRepositoryImpl(
            notificationsDbDataSource: NotificationsDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));
    //Events handling
    on<TabChangeEvent>(_onTabChange);
    on<StartAccountSyncEvent>(_onDataSync);
    on<FetchNotificationEvent>(_onFetchNotification);
  }
  // on<TabChangeEvent>((event, emit) async {
  //   emit(state.copyWith(
  //       tabIndex: event.tabIndex,
  //       isOffline: await getNetworkStatus(),
  //       key: UniqueKey()));
  // });

  // on<StartAccountSyncEvent>((event, emit) async {
  //   if (!await this.connectivityInfo.isConnected()) {
  //     emit(state.copyWith(
  //         errorMessage: noInternetConnection,
  //         status: CollectionDashboardStatus.loaded));
  //     return;
  //   }
  //   emit(state.copyWith(
  //       status: CollectionDashboardStatus.loading,
  //       message: IsolateOutboundSyncManager.shared.isStartSync
  //           ? kOutboundSynchronizationInProgressMsg
  //           : null));
  //   await IsolateOutboundSyncManager.shared.executeOutbound();
  //   await this.accountSyncManager.startAccountSync();
  //   await this.ptpmomMasterDataRepository.fetchPtpMomMasterData();
  //   await this.ptpmomMasterDataRepository.fetchPtpMomConfigurationsData();
  //   await this.ptpmomMasterDataRepository.getReceiptNumbers();
  //   await this.notificationsRepository.fetchStoredUserNotification();
  //   emit(state.copyWith(status: CollectionDashboardStatus.loaded));
  // });

  FutureOr<void> _onTabChange(
      TabChangeEvent event, Emitter<CollectionDashboardDataState> emit) async {
    emit(state.copyWith(
        tabIndex: event.tabIndex,
        isOffline: await getNetworkStatus(),
        key: UniqueKey()));
  }

  FutureOr<void> _onDataSync(StartAccountSyncEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    if (!await connectivityInfo.isConnected()) {
      emit(state.copyWith(
          errorMessage: noInternetConnection,
          status: CollectionDashboardStatus.loaded));
      return;
    }
    emit(state.copyWith(
        status: CollectionDashboardStatus.loading,
        message: IsolateOutboundSyncManager.shared.isStartSync
            ? kOutboundSynchronizationInProgressMsg
            : null));
    await IsolateOutboundSyncManager.shared.executeOutbound();
    await accountSyncManager.startAccountSync();
    await ptpmomMasterDataRepository.fetchPtpMomMasterData();
    await ptpmomMasterDataRepository.fetchPtpMomConfigurationsData();
    await ptpmomMasterDataRepository.getReceiptNumbers();
    await notificationsRepository.fetchStoredUserNotification();

    emit(state.copyWith(status: CollectionDashboardStatus.loaded));
  }

  FutureOr<void> _onFetchNotification(FetchNotificationEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    await notificationsRepository.fetchStoredUserNotification();
  }

  Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }
}
