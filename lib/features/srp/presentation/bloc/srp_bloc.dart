import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../network/network_service.dart";
import "../../data/datasource/srp_api.dart";
import "../../data/repository_impl/srp_repository_impl.dart";
import "../../domain/entities/srp_entity.dart";
import "../../domain/repository/srp_repository.dart";

part "srp_event.dart";
part "srp_state.dart";

class SrpBloc extends Bloc<SrpEvent, SrpState> {
  late SRPRepository srpRepository;

  SrpBloc({
    SRPRepository? srpRepository,
  }) : super(SrpState(status: SRPStatus.initial)) {
    this.srpRepository = srpRepository ??
        SRPRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          srpApi: SRPApi(
            CollectionNetworkClient().dio,
          ),
        );
    on<SRPInitialEvent>(_getSRPInitialData);
  }

  void _handleFailure(Emitter<SrpState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "", status: SRPStatus.failure));
  }

  Future<void> _getSRPInitialData(
      SRPInitialEvent event, Emitter<SrpState> emit) async {
    emit(state.copyWith(status: SRPStatus.loading));
    final Result<SRPDataEntity> result = await srpRepository.fetchSRPAccounts();
    if (result is Success<SRPDataEntity>) {
      emit(state.copyWith(
          srpDataEntity: result.data, status: SRPStatus.success));
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }
}
