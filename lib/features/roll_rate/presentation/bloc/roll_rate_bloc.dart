import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";

import "../../data/repository_impl/roll_rate_repository_impl.dart";
import "../../domain/entities/roll_rate_page_entity.dart";
import "../../domain/repository/roll_rate_repository.dart";
import "roll_rate_event.dart";
import "roll_rate_state.dart";

class RollRateScreenBloc extends Bloc<RollRateEvent, RollRateCompletedState> {
  late RollRateRepository roleRateRepository;
  late RollRatePageEntity rollRateData = RollRatePageEntity(pageData: {});

  RollRateScreenBloc({
    RollRateRepository? roleRateRepository,
  }) : super(RollRateCompletedState(status: RollRateStatus.initial)) {
    this.roleRateRepository = roleRateRepository ?? RollRateRepositoryImpl();
  }

  void handleFailure(Emitter<RollRateCompletedState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: RollRateStatus.failure));
  }

  Future<void> _fetchRollRate(Emitter<RollRateCompletedState> emit,
      RollRatePageEntity reqEntity) async {
    final Result<RollRatePageEntity> result =
        await roleRateRepository.fetchRollRateData();
    if (result is Success<RollRatePageEntity>) {
      //
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
