import "dart:async";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/ticket_detail_api.dart";
import "../../data/model/ticket_detail_response_model.dart";
import "../../data/model/ticket_detail_update_request_model.dart";
import "../../data/model/ticket_detail_update_response.dart";
import "../../data/repository_impl/ticket_detail_repository_impl.dart";
import "../../domain/repositories/ticket_detail_repository.dart";
part "ticket_detail_event.dart";
part "ticket_detail_state.dart";

class TicketDetailBloc extends Bloc<TicketDetailEvent, GetUserTicketDataState> {
  final TicketDetailRepository _ticketDetailRepository;

  TicketDetailBloc({TicketDetailRepository? ticketDetailRepository})
      : _ticketDetailRepository = ticketDetailRepository ??
            TicketDetailRepositoryImpl(
                networkInfo: NetworkConnectivityInfo(),
                ticketDetailApi:
                    TicketDetailApi(CollectionNetworkClient().dio)),
        super(GetUserTicketDataState(status: TicketDetailStateStatus.initial)) {
    on<GetUserTicketDetailEvent>(_onFetchUserTicketDetail);
    on<UpdateTicketEvent>(_onUpdateUserTicketDetail);
  }

  FutureOr<void> _onFetchUserTicketDetail(GetUserTicketDetailEvent event,
      Emitter<GetUserTicketDataState> emit) async {
    emit(state.copyWith(
      status: TicketDetailStateStatus.loading,
    ));

    final Result<TicketDetailResponseModel> result =
        await _ticketDetailRepository.fetchTicketDetail(
            ticketId: event.ticketId);

    if (result is Success<TicketDetailResponseModel>) {
      emit(state.copyWith(
          status: TicketDetailStateStatus.success,
          ticketDetailResponseModel: result.data));
    } else {
      emit(state.copyWith(
        status: TicketDetailStateStatus.noDataFound,
      ));
    }
  }

  FutureOr<void> _onUpdateUserTicketDetail(
      UpdateTicketEvent event, Emitter<GetUserTicketDataState> emit) async {
    emit(state.copyWith(
      status: TicketDetailStateStatus.loading,
    ));

    final Result<TicketDetailUpdateResponseModel> result =
        await _ticketDetailRepository.updateTicketDetailData(
            ticketId: event.ticket ?? "",
            ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
              description: event.description,
              attachments: event.attachments,
            ));

    if (result is Success<TicketDetailUpdateResponseModel>) {
      emit(state.copyWith(
          status: TicketDetailStateStatus.success,
          showMessage: result.data.data));
    } else {
      emit(state.copyWith(
        status: TicketDetailStateStatus.failure,
      ));
    }
  }
}
