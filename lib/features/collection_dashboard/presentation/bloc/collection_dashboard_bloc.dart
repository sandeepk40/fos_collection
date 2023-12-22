import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../data_sync/inbound/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/allocated_accountsync_repository_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../data_sync/inbound/domain/repository/allocated_accountsync_manager.dart";
import "../../../data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../data_sync/outbound/domain/repository/Isolate_outbound_sync_manager.dart";

part "collection_dashboard_event.dart";

part "collection_dashboard_state.dart";

class CollectionDashboardBloc
    extends Bloc<CollectionDashboardEvent, CollectionDashboardDataState> {
  late AllocatedAccountSyncManager accountSyncManager;
  late NetworkConnectivityInfo connectivityInfo;
  late PTPMOMMasterDataRepository ptpmomMasterDataRepository;

  CollectionDashboardBloc(
      {NetworkConnectivityInfo? connectivityInfo,
      AllocatedAccountSyncManager? accountSyncManager,
      PTPMOMMasterDataRepository? ptpmomMasterDataRepository})
      : super(const CollectionDashboardDataState(
            tabIndex: 0, status: CollectionDashboardStatus.intial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    this.accountSyncManager = accountSyncManager ??
        AllocatedAccountSyncManagerImpl(
            accountSyncRepository: AllocatedAccountSyncRepositoryImpl(),
            storage: Storage.localManager);
    this.ptpmomMasterDataRepository = ptpmomMasterDataRepository ??
        PTPMOMMasterDataRepositoryImpl(
            dataSource: PTPMOMMasterDataDBSourceImpl());
    on<TabChangeEvent>((event, emit) async {
      emit(state.copyWith(
          tabIndex: event.tabIndex, isOffline: await getNetworkStatus()));
    });

    on<StartAccountSyncEvent>((event, emit) async {
      if (!await this.connectivityInfo.isConnected()) {
        emit(state.copyWith(
            errorMessage: noInternetConnection,
            status: CollectionDashboardStatus.loaded));
        return;
      }
      emit(state.copyWith(
          status: CollectionDashboardStatus.loading,
          toastMessage: IsolateOutboundSyncManager.shared.isStartSync
              ? kOutboundSynchronizationInProgressMsg
              : null));
      await IsolateOutboundSyncManager.shared.executeOutbound();
      await this.accountSyncManager.startAccountSync();
      await this.ptpmomMasterDataRepository.fetchPtpMomMasterData();
      await this.ptpmomMasterDataRepository.fetchPtpMomConfigurationsData();
      await this.ptpmomMasterDataRepository.getReceiptNumbers();
      emit(state.copyWith(status: CollectionDashboardStatus.loaded));
    });
  }

  Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }
}
