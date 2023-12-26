import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_issue_data_model.dart";
import "package:fos_collection/features/helpdesk/data/model/raise_a_ticket_data.dart";
import "package:fos_collection/features/helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:fos_collection/features/helpdesk/data/repository_impl/helpdesk_repository_impl.dart";
import "package:mocktail/mocktail.dart";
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
        helpdeskBloc =
            HelpDeskBloc(helpdeskRepository: mockHelpdeskRepositoryImpl)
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

  group("Helpdesk Bloc test", () {
    // Sub Issue Type Selected
    test("emit when Sub Issue Type  is Selected", () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.last.issueName, 1));
      helpdeskBloc.add(OnSelectedSubIssue(data.issueList.last.subIssues.first));
      helpdeskBloc.add(OnCommentUpdated("None"));

      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedIssuePosition = 1;
      expected.selectedSubIssue = data.issueList.last.subIssues.first;
      expected.comments = "None";
      expected.ticketId = "";
      expected.isSubmitEnabled = true;
      expected.files = [];

      var expected1 = RaiseATicketData();
      expected1.selectedIssue = data.issueList.last.issueName;
      expected1.selectedIssuePosition = 1;
      expected1.selectedSubIssue = data.issueList.last.subIssues.first;
      expected1.comments = "None";
      expected1.ticketId = "";
      expected1.isSubmitEnabled = true;
      expected1.files = [];
      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          state_key: ValueKey(helpdeskBloc.count + 1),
          status: HelpDeskCreateTicketStatus.none);
      var expectedState2 = helpdeskBloc.state.copyWith(
          data: expected1,
          state_key: ValueKey(helpdeskBloc.count + 2),
          status: HelpDeskCreateTicketStatus.none);
      final expectedStates = [expectedState1, expectedState2, expectedState2];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Sub Issue Type  is Selected", () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.last.issueName, 1));
      helpdeskBloc.add(OnSelectedSubIssue(data.issueList.last.subIssues.first));

      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedIssuePosition = 1;
      expected.selectedSubIssue = data.issueList.last.subIssues.first;
      expected.comments = "None";
      expected.ticketId = "";
      expected.isSubmitEnabled = true;
      expected.files = [];

      var expected1 = RaiseATicketData();
      expected1.selectedIssue = data.issueList.last.issueName;
      expected1.selectedIssuePosition = 1;
      expected1.selectedSubIssue = data.issueList.last.subIssues.first;
      expected1.comments = "None";
      expected1.ticketId = "";
      expected1.isSubmitEnabled = true;
      expected1.files = [];
      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          state_key: ValueKey(helpdeskBloc.count + 1),
          status: HelpDeskCreateTicketStatus.none);
      var expectedState2 = helpdeskBloc.state.copyWith(
          data: expected1,
          state_key: ValueKey(helpdeskBloc.count + 2),
          status: HelpDeskCreateTicketStatus.none);
      final expectedStates = [expectedState1, expectedState2];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Issue Type - ${data.issueList.first.issueName} is Selected",
        () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.first.issueName, 0));
      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.first.issueName;
      expected.selectedSubIssue = "";
      expected.selectedIssuePosition = 0;
      expected.comments = "None";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            state_key: ValueKey(helpdeskBloc.count + 1),
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Issue Type - ${data.issueList.last.issueName} is Selected",
        () async {
      helpdeskBloc.add(OnSelectedIssue(data.issueList.last.issueName, 1));
      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedIssuePosition = 1;
      expected.selectedSubIssue = "";
      expected.comments = "None";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            state_key: ValueKey(helpdeskBloc.count + 1),
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
