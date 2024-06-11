import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/datasource/raise_helpdesk_ticket_api.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/helpdesk_issue_data_model.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/raise_a_ticket_data.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/repository_impl/raise_ticket_helpdesk_repository_impl.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/presentation/bloc/helpdesk_create_ticket_bloc.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockHelpdeskCreateTicketApi extends Mock
    implements RaiseHelpdeskTicketApi {
  MockHelpdeskCreateTicketApi(MockDio mockDio);
}

class MockHelpdeskRepositoryImpl extends Mock
    implements RaiseTicketHelpdeskRepositoryImpl {
  MockHelpdeskRepositoryImpl(
    MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
    MockHelpdeskCreateTicketApi mockHelpdeskCreateTicketApi,
  );
}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockDio extends Mock implements Dio {}

void main() {
  late RaiseTicketHelpDeskBloc helpdeskBloc;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockHelpdeskCreateTicketApi mockHelpdeskCreateTicketApi;
  late MockDio mockDio;
  late MockHelpdeskRepositoryImpl mockHelpdeskRepositoryImpl;
  late UserSessionInfo userSessionInfo;
  setUp(() => {
        mockDio = MockDio(),
        mockUserInfoRepository = MockUserInfoRepository(),
        userSessionInfo = UserSessionInfo(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockHelpdeskCreateTicketApi = MockHelpdeskCreateTicketApi(mockDio),
        mockHelpdeskRepositoryImpl = MockHelpdeskRepositoryImpl(
          mockNetworkConnectivityInfo,
          mockHelpdeskCreateTicketApi,
        ),
        userSessionInfo.userInfoEntity = UserInfoEntity(emailId: ""),
        helpdeskBloc = RaiseTicketHelpDeskBloc(
          helpdeskRepository: mockHelpdeskRepositoryImpl,
        )
      });

  RaiseATicketData data = RaiseATicketData();
  var value = IssueSubIssueData(
      issueName: kIssueType1,
      subIssues: [kLoginIssue, kCrashIssue, kDeRegisterIssue, kOtherIssue]);
  data.issueList.add(value);
  value = IssueSubIssueData(
      issueName: kIssueType2,
      subIssues: [kReceiptIssue, kQRIssue, kSOAIssue, kOtherIssue]);
  data.issueList.add(value);

  var file1 = XFile("test/resources/test_image.png");
  var file2 = XFile("", name: "", mimeType: kTIFFMime);
  data.files.add(file1);
  data.files.add(file2);

  group("Helpdesk Bloc test", () {
    test("emit when page is launched", () async {
      var expected = RaiseATicketData();
      List<IssueSubIssueData> helpdeskIssueTypesDropDropdownList = [
        IssueSubIssueData(issueName: kIssueType1, subIssues: [
          kLoginIssue,
          kCrashIssue,
          kDeRegisterIssue,
          kOtherIssue
        ]),
        IssueSubIssueData(
            issueName: kIssueType2,
            subIssues: [kReceiptIssue, kQRIssue, kSOAIssue, kOtherIssue])
      ];

      MasterConfig.helpdeskIssueTypesDropDropdownList = [
        NestedConfigDropdown(value: kIssueType1, children: [
          NestedConfigDropdown(value: kLoginIssue),
          NestedConfigDropdown(value: kCrashIssue),
          NestedConfigDropdown(value: kDeRegisterIssue),
          NestedConfigDropdown(value: kOtherIssue),
        ]),
        NestedConfigDropdown(value: kIssueType2, children: [
          NestedConfigDropdown(value: kReceiptIssue),
          NestedConfigDropdown(value: kQRIssue),
          NestedConfigDropdown(value: kSOAIssue),
          NestedConfigDropdown(value: kOtherIssue),
        ]),
      ];

      expected.issueList.addAll(helpdeskIssueTypesDropDropdownList);
      helpdeskBloc.add(GetInitialValues());

      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count),
          status: HelpDeskCreateTicketStatus.none);

      final expectedStates = [expectedState1];

      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when A file is selected", () async {
      helpdeskBloc.add(UpdateMediaList(fileList: data.files));

      var expected = RaiseATicketData();
      expected.selectedIssue = "";
      expected.selectedIssuePosition = -1;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = data.files;

      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count + 1),
          status: HelpDeskCreateTicketStatus.none);
      final expectedStates = [expectedState1];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when A file is removed", () async {
      helpdeskBloc.add(UpdateMediaList(fileList: data.files));
      helpdeskBloc.add(OnMediaItemRemoved(index: 1, fileList: data.files));

      var expected = RaiseATicketData();
      expected.selectedIssue = "";
      expected.selectedIssuePosition = -1;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [data.files.first];

      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count + 1),
          status: HelpDeskCreateTicketStatus.none);
      final expectedStates = [expectedState1];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Comment is added", () async {
      helpdeskBloc.add(OnSelectedIssue(
          selectedIssue: data.issueList.last.issueName, selectedIndex: 1));
      helpdeskBloc.add(OnSelectedSubIssue(
          selectedSubIssue: data.issueList.last.subIssues.last));
      helpdeskBloc.add(OnCommentUpdated(comments: "message"));

      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedIssuePosition = 1;
      expected.selectedSubIssue = data.issueList.last.subIssues.last;
      expected.comments = "message";
      expected.ticketId = "";
      expected.isSubmitEnabled = true;
      expected.files = [];

      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count + 1),
          status: HelpDeskCreateTicketStatus.none);
      var expectedState2 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count + 2),
          status: HelpDeskCreateTicketStatus.none);
      var expectedState3 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count + 3),
          status: HelpDeskCreateTicketStatus.none);
      final expectedStates = [expectedState1, expectedState2, expectedState3];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Sub Issue Type  is Selected", () async {
      helpdeskBloc.add(OnSelectedIssue(
          selectedIssue: data.issueList.last.issueName, selectedIndex: 1));
      helpdeskBloc.add(OnSelectedSubIssue(
          selectedSubIssue: data.issueList.last.subIssues.first));

      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedIssuePosition = 1;
      expected.selectedSubIssue = data.issueList.last.subIssues.first;
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = true;
      expected.files = [];

      var expected1 = RaiseATicketData();
      expected1.selectedIssue = data.issueList.last.issueName;
      expected1.selectedIssuePosition = 1;
      expected1.selectedSubIssue = data.issueList.last.subIssues.first;
      expected1.comments = "";
      expected1.ticketId = "";
      expected1.isSubmitEnabled = true;
      expected1.files = [];
      var expectedState1 = helpdeskBloc.state.copyWith(
          data: expected,
          key: ValueKey(helpdeskBloc.count + 1),
          status: HelpDeskCreateTicketStatus.none);
      var expectedState2 = helpdeskBloc.state.copyWith(
          data: expected1,
          key: ValueKey(helpdeskBloc.count + 2),
          status: HelpDeskCreateTicketStatus.none);
      final expectedStates = [expectedState1, expectedState2];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Issue Type - ${data.issueList.first.issueName} is Selected",
        () async {
      helpdeskBloc.add(OnSelectedIssue(
          selectedIssue: data.issueList.first.issueName, selectedIndex: 0));
      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.first.issueName;
      expected.selectedSubIssue = "";
      expected.selectedIssuePosition = 0;
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            key: ValueKey(helpdeskBloc.count + 1),
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Issue Type - ${data.issueList.last.issueName} is Selected",
        () async {
      helpdeskBloc.add(OnSelectedIssue(
          selectedIssue: data.issueList.last.issueName, selectedIndex: 1));
      var expected = RaiseATicketData();
      expected.selectedIssue = data.issueList.last.issueName;
      expected.selectedIssuePosition = 1;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            key: ValueKey(helpdeskBloc.count + 1),
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when Submitted", () async {
      helpdeskBloc.add(OnSubmitEvent());
      var expected = RaiseATicketData();
      expected.selectedIssue = "";
      expected.selectedIssuePosition = -1;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      UserInfoEntity userInfo = UserInfoEntity(emailId: "");
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfo));

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.loading,
            key: ValueKey(helpdeskBloc.count + 1),
            isShowLoader: true,
            data: expected),
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.failure,
            key: ValueKey(helpdeskBloc.count + 2),
            isShowLoader: false,
            data: expected),
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
    test("emit when reset", () async {
      helpdeskBloc.add(ResetDataEvent());
      var expected = RaiseATicketData();
      expected.selectedIssue = "";
      expected.selectedIssuePosition = -1;
      expected.selectedSubIssue = "";
      expected.comments = "";
      expected.ticketId = "";
      expected.isSubmitEnabled = false;
      expected.files = [];

      final expectedStates = [
        HelpDeskLoadedState(
            status: HelpDeskCreateTicketStatus.none,
            key: ValueKey(helpdeskBloc.count),
            isReset: true,
            data: expected)
      ];
      expectLater(helpdeskBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
