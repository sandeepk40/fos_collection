import "dart:async";
import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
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
  late UserInfoRepository userInfoRepository;

  HelpDeskTicketBloc({
    HelpdeskRepository? helpdeskRepository,
    UserInfoRepository? userInfoRepository,
  }) : super(
            GetUserTicketDataState(status: HelpdeskTicketStateStatus.initial)) {
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    this.helpdeskRepository = helpdeskRepository ??
        HelpdeskRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            helpdeskTicketApi:
                HelpdeskTicketApi(CollectionNetworkClient().dio));

    on<GetUserTicketEvent>(_onFetchUserTicket);
  }

  FutureOr<void> _onFetchUserTicket(
      GetUserTicketEvent event, Emitter<GetUserTicketDataState> emit) async {
    emit(state.copyWith(
      status: HelpdeskTicketStateStatus.loading,
    ));

    UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();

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
