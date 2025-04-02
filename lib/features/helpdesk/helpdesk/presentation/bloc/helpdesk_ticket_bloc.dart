import "dart:async";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../data_sync/inbound/data/datasource/config_api.dart";
import "../../../../data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "../../../../data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "../../data/datasource/helpdesk_ticket_api.dart";
import "../../data/model/helpdesk_get_ticket_response_model.dart";
import "../../data/repository_impl/helpdesk_repository_impl.dart";
import "../../domain/repositories/helpdesk_repository.dart";
import "../../helpdesk_constants.dart";
part "helpdesk_ticket_event.dart";
part "helpdesk_ticket_state.dart";

class HelpDeskTicketBloc
    extends Bloc<HelpdeskTicketEvent, GetUserTicketDataState> {
  late HelpdeskRepository helpdeskRepository;
  late ConfigMasterDataRepository configMasterDataRepository;
  HelpDeskTicketBloc({
    HelpdeskRepository? helpdeskRepository,
    ConfigMasterDataRepository? configMasterDataRespository,
  }) : super(
            GetUserTicketDataState(status: HelpdeskTicketStateStatus.initial)) {
    this.helpdeskRepository = helpdeskRepository ??
        HelpdeskRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            helpdeskTicketApi:
                HelpdeskTicketApi(CollectionNetworkClient().dio));
    this.configMasterDataRepository = configMasterDataRespository ?? ConfigMasterDataRepositoryImpl(connectivityInfo: NetworkConnectivityInfo(),configApi: ConfigApi(CollectionNetworkClient().dio));
    on<GetUserTicketEvent>(_onFetchUserTicket);
  }

  FutureOr<void> _onFetchUserTicket(
      GetUserTicketEvent event, Emitter<GetUserTicketDataState> emit) async {
    emit(state.copyWith(
      status: HelpdeskTicketStateStatus.loading,
    ));

    UserInfoEntity userInfoEntity = UserSessionInfo().userInfoEntity;
    await configMasterDataRepository.fetchMasterConfigData();
    if (userInfoEntity.emailId?.isNotEmpty == true) {
      Result<HelpdeskGetTicketResponseModel> result = await helpdeskRepository
          .getTicket(email: userInfoEntity.emailId ?? "");

      if (result is Success<HelpdeskGetTicketResponseModel>) {
        emit(state.copyWith(
            status: HelpdeskTicketStateStatus.success,
            listHelpdeskTicketOpen: _getFliterTicketBasedOnStatus(
                status: HelpdeskConstants.kOpen,
                helpdeckTicketList: result.data.data?.listOfTickets ?? []),
            listHelpdeskTicketResolved: _getFliterTicketBasedOnStatus(
                status: HelpdeskConstants.kResolved,
                helpdeckTicketList: result.data.data?.listOfTickets ?? [])));
      } else {
        emit(state.copyWith(
          status: HelpdeskTicketStateStatus.noDataFound,
        ));
      }
    } else {
      emit(state.copyWith(
        status: HelpdeskTicketStateStatus.noDataFound,
      ));
    }
  }

  List<HelpdeskTicketData> _getFliterTicketBasedOnStatus(
      {required List<HelpdeskTicketData> helpdeckTicketList,
      required String status}) {
    return helpdeckTicketList
        .where((helpdeskTicket) => helpdeskTicket.status == status)
        .toList();
  }
}
