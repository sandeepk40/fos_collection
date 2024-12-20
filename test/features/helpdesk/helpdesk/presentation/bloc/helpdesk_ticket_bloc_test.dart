import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/helpdesk/helpdesk/data/model/helpdesk_get_ticket_response_model.dart";
import "package:fos_collection/features/helpdesk/helpdesk/domain/repositories/helpdesk_repository.dart";
import "package:fos_collection/features/helpdesk/helpdesk/helpdesk_constants.dart";
import "package:fos_collection/features/helpdesk/helpdesk/presentation/bloc/helpdesk_ticket_bloc.dart";
import "package:fos_collection/features/payment/presentation/bloc/dynamic_qr_code_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

class MockHelpdeskRepository extends Mock implements HelpdeskRepository {}

void main() {
  late HelpDeskTicketBloc helpDeskTicketBloc;
  late MockHelpdeskRepository mockHelpdeskRepository;
  late UserSessionInfo userSessionInfo;
  late HelpdeskGetTicketResponseModel mockHelpdeskGetTicketResponseModel;

  setUp(() => {
        mockHelpdeskRepository = MockHelpdeskRepository(),
        userSessionInfo = UserSessionInfo(),
        mockHelpdeskGetTicketResponseModel = HelpdeskGetTicketResponseModel(
          status: "success",
          data: Data(
            listOfTickets: [
              HelpdeskTicketData(
                ticketId: 1,
                status: HelpdeskConstants.kOpen,
              )
            ],
          ),
        ),
        userSessionInfo.userInfoEntity = UserInfoEntity(emailId: "test"),
        helpDeskTicketBloc = HelpDeskTicketBloc(
          helpdeskRepository: mockHelpdeskRepository,
        )
      });

  group("helpdesk_ticket_bloc testcase", () {
    test("should emit state nodatafound on no email address", () async {
      // Arrange
      // Act
      userSessionInfo.userInfoEntity = UserInfoEntity();
      helpDeskTicketBloc.add(GetUserTicketEvent());

      // Assert
      final expectedStates = [
        helpDeskTicketBloc.state.copyWith(
          status: HelpdeskTicketStateStatus.loading,
        ),
        helpDeskTicketBloc.state.copyWith(
          status: HelpdeskTicketStateStatus.noDataFound,
        ),
      ];
      expectLater(helpDeskTicketBloc.stream, emitsInOrder(expectedStates));
    });

    test("should emit state nodatafound on getTicket failure", () async {
      // Arrange
      when(() => mockHelpdeskRepository.getTicket(email: "test")).thenAnswer(
          (_) => Future.value(Result.failure(ErrorResponse("", []))));
      // Act
      helpDeskTicketBloc.add(GetUserTicketEvent());

      // Assert
      final expectedStates = [
        helpDeskTicketBloc.state.copyWith(
          status: HelpdeskTicketStateStatus.loading,
        ),
        helpDeskTicketBloc.state.copyWith(
          status: HelpdeskTicketStateStatus.noDataFound,
        ),
      ];
      expectLater(helpDeskTicketBloc.stream, emitsInOrder(expectedStates));
    });

    test("should emit state success on getTicket api success", () async {
      // Arrange
      when(() => mockHelpdeskRepository.getTicket(email: "test"))
          .thenAnswer((_) => Future.value(Result.success(
                mockHelpdeskGetTicketResponseModel,
              )));
      // Act
      helpDeskTicketBloc.add(GetUserTicketEvent());
      helpDeskTicketBloc.state.copyWith();

      // Assert
      final expectedStates = [
        helpDeskTicketBloc.state.copyWith(
          status: HelpdeskTicketStateStatus.loading,
        ),
        helpDeskTicketBloc.state.copyWith(
          status: HelpdeskTicketStateStatus.success,
          listHelpdeskTicketOpen:
              mockHelpdeskGetTicketResponseModel.data?.listOfTickets ?? [],
          listHelpdeskTicketResolved: [],
        ),
      ];
      expectLater(helpDeskTicketBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
