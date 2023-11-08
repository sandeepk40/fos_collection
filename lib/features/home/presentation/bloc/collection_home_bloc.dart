import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:fos_collection/features/allocated_accountsync/domain/repository/ptp_mom_master_data_manager.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../allocated_accountsync/domain/repository/allocated_accountsync_manager.dart";

part "collection_home_event.dart";

part "collection_home_state.dart";

class CollectionHomeBloc
    extends Bloc<CollectionHomeEvent, CollectionHomeState> {
  final AllocatedAccountSyncManager accountSyncManager;
  final PTPMOMMasterDataManager ptpMOMMasterDataManager;
  final NetworkConnectivityInfo connectivityInfo;

  CollectionHomeBloc(
      {required this.connectivityInfo,
      required this.accountSyncManager,
      required this.ptpMOMMasterDataManager})
      : super(CollectionHomeInitial()) {
    on<StartAccountSyncEvent>((event, emit) async {
      if (!await connectivityInfo.isConnected()) {
        emit(const CollectionHomeFailureState("No Internet connectivity"));
        emit(CollectionHomeLoadedState());
        return;
      }
      emit(CollectionHomeLoadingState());
      await accountSyncManager.startAccountSync();
      await ptpMOMMasterDataManager.startPTPMasterDataSync();
      emit(CollectionHomeLoadedState());
    });
  }
}
