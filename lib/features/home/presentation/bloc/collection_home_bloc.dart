import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_repository_impl.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../allocated_accountsync/domain/repository/allocated_accountsync_manager.dart";

part "collection_home_event.dart";

part "collection_home_state.dart";

class CollectionHomeBloc
    extends Bloc<CollectionHomeEvent, CollectionHomeState> {
  final AllocatedAccountSyncManager accountSyncManager;
  final NetworkConnectivityInfo connectivityInfo;
  final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl;

  CollectionHomeBloc(
      {required this.connectivityInfo,
      required this.accountSyncManager,
      required this.ptpmomMasterDataRepositoryImpl})
      : super(CollectionHomeInitial()) {
    on<StartAccountSyncEvent>((event, emit) async {
      if (!await connectivityInfo.isConnected()) {
        emit(const CollectionHomeFailureState("No Internet connectivity"));
        emit(CollectionHomeLoadedState());
        return;
      }
      emit(CollectionHomeLoadingState());
      await accountSyncManager.startAccountSync();
      await ptpmomMasterDataRepositoryImpl.fetchPtpMomMasterData();
      await ptpmomMasterDataRepositoryImpl.fetchPtpMomConfigurationsData();
      emit(CollectionHomeLoadedState());
    });
  }
}
