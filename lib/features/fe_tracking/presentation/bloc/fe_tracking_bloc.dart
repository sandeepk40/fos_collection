import "package:bloc/bloc.dart";
import "package:flutter/cupertino.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../network/network_service.dart";
import "../../data/datasource/fe_tracking_api.dart";
import "../../data/repository_impl/fe_tracking_repository_impl.dart";
import "../../domain/entities/fe_tracking_entity.dart";
import "../../domain/repositories/fe_tracking_repository.dart";
import "fe_tracking_event.dart";
import "fe_tracking_state.dart";

class FETrackingBloc extends Bloc<FETrackingEvent, FETrackingState> {
  late FETrackingRepository feTrackingRepository;
  FETrackingBloc({FETrackingRepository? feTrackingRepository})
      : super(FETrackingState(status: FETrackingStatus.initial)) {
    this.feTrackingRepository = feTrackingRepository ??
        FETrackingRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            feTrackingApi: FETrackingApi(CollectionNetworkClient().dio));

    on<FETrackingInitialEvent>(_getFETrackingDetails);
  }

  Future<void> _getFETrackingDetails(
      FETrackingInitialEvent event, Emitter<FETrackingState> emit) async {
    final Result<FETrackingDataEntity> result =
        await feTrackingRepository.getFETrackingDetails();
    if (result is Success<FETrackingDataEntity>) {
    } else if (result is Fail) {}
  }
}
