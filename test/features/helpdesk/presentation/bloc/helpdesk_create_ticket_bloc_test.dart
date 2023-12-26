import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_issue_data_model.dart";
import "package:fos_collection/features/helpdesk/data/model/raise_a_ticket_data.dart";
import "package:fos_collection/features/helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:fos_collection/features/helpdesk/data/repository_impl/helpdesk_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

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
    mockHelpdeskRepositoryImpl = MockHelpdeskRepositoryImpl(
      mockNetworkConnectivityInfo,
      mockHelpdeskCreateTicketApi,
    ),

    helpdeskBloc = HelpDeskBloc(helpdeskRepository: mockHelpdeskRepositoryImpl)
  });

  RaiseATicketData data = RaiseATicketData();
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



  group("Helpdesk Bloc test", ()
  {
    test(
        "emit when Issue Type - ${data.issueList.first.issueName} is Selected", () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.first.issueName, 0));
      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.first.issueName;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            state_key: ValueKey(0),
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test(
        "emit when Issue Type - ${data.issueList.last.issueName} is Selected", () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.last.issueName, 0));
      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            state_key: ValueKey(1),
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
