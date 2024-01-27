import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../data/datasource/remote/view_pay_in_slip_api.dart";
import "../../data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "../../domain/entities/view_pay_in_slip_entity.dart";
import "../../domain/repositories/view_pay_in_slip_repository.dart";

part "view_pay_in_slip_event.dart";
part "view_pay_in_slip_state.dart";

class ViewPayInSlipBloc extends Bloc<ViewPayInSlipEvent, ViewPayInSlipState> {
  late ViewPayInSlipRepository viewPayInSlipRepository;
  List<ViewPayInSlipEntity> listViewPayInSlips = [];
  final Map<ViewPayInSlipType, int> _pisTypeCount = {};

  ViewPayInSlipBloc([ViewPayInSlipRepository? viewPayInSlipRepo])
      : super(ViewPayInSlipInitialState()) {
    viewPayInSlipRepository = viewPayInSlipRepo ??
        ViewPayInSlipRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            viewPayInSlipApi: ViewPayInSlipApi(DioHelper.getDioClientMockoon())
            // ViewPayInSlipApi(CollectionNetworkClient().dio),
            );
    on<GetViewPaySlipEvent>(_fetchViewPayInSlips);
    on<OnTapFliterViewPaySlipTypeEvent>(_getFilterViewPayInSlips);
  }

  //Fetch Pay In Slips API Calls
  FutureOr<void> _fetchViewPayInSlips(
      ViewPayInSlipEvent event, Emitter<ViewPayInSlipState> emit) async {
    emit(ViewPayInSlipInitialState());
    final Result<ViewPayInSlipDataEntity> result =
        await viewPayInSlipRepository.fetchViewPayInSlips();
    if (result is Success<ViewPayInSlipDataEntity>) {
      listViewPayInSlips.addAll(result.data.viewPayInSlips);
      for (var pisType in ViewPayInSlipType.values) {
        _pisTypeCount[pisType] = (pisType == ViewPayInSlipType.all
                ? listViewPayInSlips
                : listViewPayInSlips
                    .where((e) => e.statusType == pisType)
                    .toList())
            .length;
      }
      emit(ViewPayInSlipLoadedState(listViewPayInSlips, _pisTypeCount));
    } else if (result is Fail) {
      emit(ViewPayInSlipFailedState((result as Fail).errorMessage ?? ""));
    }
  }

  FutureOr<void> _getFilterViewPayInSlips(
      OnTapFliterViewPaySlipTypeEvent event, Emitter<ViewPayInSlipState> emit) {
    emit(ViewPayInSlipInitialState());
    emit(
      ViewPayInSlipLoadedState(
        event.viewPayInSlipType == ViewPayInSlipType.all
            ? listViewPayInSlips
            : listViewPayInSlips
                .where(
                    (element) => element.statusType == event.viewPayInSlipType)
                .toList(),
        _pisTypeCount,
      ),
    );
  }
}
