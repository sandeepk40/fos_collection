import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/helpdesk/data/model/raise_a_ticket_data.dart";
import "package:fos_collection/features/helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/unbatched_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/create_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}
/*
class MockHelpdeskCreateTicketApi extends Mock
    implements HelpdeskCreateTicketApi {
  MockHelpdeskCreateTicketApi(MockDio mockDio);
}


class MockHelpdeskRepositoryImpl extends Mock
    implements HelpdeskRepositoryImpl {
  MockHelpdeskRepositoryImpl(
      MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
      MockHelpdeskCreateTicketApi mockHelpdeskCreateTicketApi,
      );
}
class MockDio extends Mock implements Dio {}

void main() {
  late HelpDeskBloc helpdeskBloc;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockHelpdeskCreateTicketApi mockHelpdeskCreateTicketApi;
  late MockDio mockDio;
  late MockHelpdeskRepositoryImpl mockHelpdeskRepositoryImpl;
  setUp(() => {
    mockDio = MockDio(),
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
    mockHelpdeskCreateTicketApi = MockHelpdeskCreateTicketApi(mockDio),
    MockHelpdeskRepositoryImpl = MockHelpdeskRepositoryImpl(
      mockNetworkConnectivityInfo,
      mockHelpdeskCreateTicketApi,
    ),

    helpdeskBloc = HelpDeskBloc(MockHelpdeskRepositoryImpl)
  });

  RaiseATicketData data;
  addData(data);

  void addData(RaiseATicketData data){
    var value = IssueSubIssueData(issueName: kIssueType1, subIssues: [
      kLoginIssue,
      kAppPerformanceIssue,
      kCrashIssue,
      kDeRegisterIssue,
      kOtherIssue
    ]);
    data.issueList.add(value);
    value = IssueSubIssueData(
        issueName: kIssueType2,
        subIssues: [kReceiptIssue, kQRIssue, kSOAIssue, kOtherIssue]);
    data.issueList.add(value);
  }


  group("Helpdesk Bloc test", ()
  {
    test(
        "emit when Issue Type is Selected", () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.first.issueName, 0));
      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            state_key: ValueKey(0),
            data: data),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
  });
}*/
