import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "package:storage/storage_manager.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../injection_container.dart";
import "../../../allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "../../../allocated_accountsync/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "../../../allocated_accountsync/data/repository_impl/allocated_accountsync_repository_impl.dart";
import "../../../allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";
import "../../../allocated_accountsync/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../allocated_accountsync/domain/repository/allocated_accountsync_manager.dart";
import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";

part 'collection_dashboard_event.dart';

part 'collection_dashboard_state.dart';

class CollectionDashboardBloc
    extends Bloc<CollectionDashboardEvent, CollectionDashboardDataState> {
  late AllocatedAccountSyncManager accountSyncManager;
  late NetworkConnectivityInfo connectivityInfo;
  late PTPMOMMasterDataRepository ptpmomMasterDataRepository;

  // late OutboundSyncManager outboundSyncManager;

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
            dataSource: PTPMOMMasterDataDBSourceImpl(realm: sl<Realm>()));
    on<CollectionDashboardEvent>((event, emit) async {
      if (event is TabChangeEvent) {
        emit(state.copyWith(
            tabIndex: event.tabIndex, isOffline: await getNetworkStatus()));
      }
    });

    on<StartAccountSyncEvent>((event, emit) async {
      // sl<IsolateOutboundSyncManager>().executeOutbound();

      if (!await this.connectivityInfo.isConnected()) {
        emit(state.copyWith(
            errorMessage: noInternetConnection,
            status: CollectionDashboardStatus.loaded));
        return;
      }
      emit(state.copyWith(status: CollectionDashboardStatus.loading));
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
