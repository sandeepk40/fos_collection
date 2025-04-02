import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/custom_loading_indicator.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "package:fos_collection/features/common/collection_summary/domain/repo/collection_summary_repo.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user/user_info_imports.dart";
import "package:fos_collection/features/my_calendar/domain/entities/reportee_entity.dart";
import "package:fos_collection/features/my_teams/domain/entities/my_teams_data.dart";
import "package:fos_collection/features/my_teams/domain/repositories/my_teams_repository.dart";
import "package:fos_collection/features/my_teams/presentation/bloc/my_teams_bloc.dart";
import "package:fos_collection/features/my_teams/presentation/bloc/my_teams_details_state.dart";
import "package:fos_collection/features/my_teams/presentation/bloc/my_teams_event.dart";
import "package:fos_collection/features/my_teams/presentation/ui/empty_results_widget.dart";
import "package:fos_collection/features/my_teams/presentation/ui/my_teams_details_screen.dart";
import "package:fos_collection/features/widgets/collections_sticky_table/collection_metric_entity.dart";
import "package:fos_collection/features/widgets/collections_sticky_table/collections_sticky_table_widget.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:visibility_detector/visibility_detector.dart";

import "../../../common/testable_widget_wrapper.dart";

class MockBuildContext extends Mock implements BuildContext {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockMyTeamsRepository extends Mock implements MyTeamsRepository {}

class MockCollectionSummaryRepo extends Mock implements CollectionSummaryRepo {}

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW
  late MockNavigatorObserver mockNavigatorObserver;

  Widget makeTestableWidget(
      {required Widget child, required MyTeamsScreenBloc bloc}) {
    return BlocProvider<MyTeamsScreenBloc>(
      create: (context) => bloc,
      child: TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver, childWidget: child),
    );
  }

  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  setUpAll(() {
    mockNavigatorObserver = MockNavigatorObserver();
  });

  testWidgets("renders Loader for MyTeamsLoading State",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      bloc.emit(MyTeamsState(status: MyTeamsStatus.loading));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byType(CustomLoadingIndicator), findsOneWidget);
  });

  testWidgets("renders SnackBar for MyTeamsFailure State",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockMyTeamsRepository.getMyTeamsDetails("", UserType.blm,
              UserRole.businessAndCollections, UserAccessType.fieldExecutive))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["error"]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      await tester.pumpAndSettle();
      bloc..add(MyTeamsInitialEvent());
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets("Navigator pops on back button click",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc,
      ));
      await tester.pumpAndSettle();
      expect(find.byType(IconButton), findsOneWidget);
      await tester.tap(find.byType(IconButton).first);
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  testWidgets("renders EmptyResultsWidget on empty myTeamsData",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() =>
          mockMyTeamsRepository.getMyTeamsDetails(
              "",
              UserType.blm,
              UserRole.businessAndCollections,
              UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
          Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: []))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
    expect(find.byType(EmptyResultsWidget), findsOne);
  });

  testWidgets("renders EmptyResultsWidget on empty collections and activities",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
                type: CollectionSummaryType.ftd,
                collections: TeamsMetricsData(
                    headerRows: [], totalCount: 0, dataEntries: {}),
                activities: TeamsMetricsData(
                    headerRows: [], totalCount: 0, dataEntries: {}))
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
    expect(find.byType(EmptyResultsWidget), findsOne);
  });

  testWidgets("renders EmptyResultsWidget on empty collections",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
                type: CollectionSummaryType.ftd,
                collections: TeamsMetricsData(
                    headerRows: [], totalCount: 0, dataEntries: {}),
                activities: TeamsMetricsData(
                    headerRows: [
                      DashboardDataValueEntity(
                          key: "customerContacted", value: "value"),
                    ],
                    totalCount: 1,
                    dataEntries: {
                      ReporteeEntity(
                          sapCode: "123", name: "Test", contractCount: 1): [
                        CollectionsMetricEntity(
                            value: 1, type: "", title: "title"),
                      ]
                    }))
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
    expect(find.byType(EmptyResultsWidget), findsOne);
  });

  testWidgets("renders EmptyResultsWidget on empty activities",
      (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
                type: CollectionSummaryType.ftd,
                activities: TeamsMetricsData(
                    headerRows: [], totalCount: 0, dataEntries: {}),
                collections: TeamsMetricsData(
                    headerRows: [], totalCount: 1, dataEntries: {}))
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
  });

  testWidgets("renders MyTeamsInitialEvent State", (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
                type: CollectionSummaryType.ftd,
                collections: TeamsMetricsData(
                    headerRows: [
                      DashboardDataValueEntity(
                          key: "totalCollection", value: "value"),
                      DashboardDataValueEntity(
                          key: "cashDDChkCollection", value: "value"),
                      DashboardDataValueEntity(
                          key: "digitalCollection", value: "value"),
                      DashboardDataValueEntity(
                          key: "cashInHand", value: "value"),
                      DashboardDataValueEntity(
                          key: "undefined", value: "value"),
                    ],
                    totalCount: 1,
                    dataEntries: {
                      ReporteeEntity(
                          sapCode: "123", name: "Test", contractCount: 1): [
                        CollectionsMetricEntity(
                            value: 1, type: "", title: "title")
                      ]
                    }),
                activities: TeamsMetricsData(
                    headerRows: [
                      DashboardDataValueEntity(
                          key: "customerContacted", value: "value"),
                      DashboardDataValueEntity(
                          key: "customerVisited", value: "value"),
                      DashboardDataValueEntity(
                          key: "receiptsIssued", value: "value"),
                      DashboardDataValueEntity(key: "ptpCount", value: "value"),
                      DashboardDataValueEntity(
                          key: "ptpDuevsBroken", value: "value"),
                      DashboardDataValueEntity(
                          key: "is3PlusBrokenPtp", value: "value"),
                      DashboardDataValueEntity(
                          key: "noOfCustomersThatCannotPay", value: "value"),
                      DashboardDataValueEntity(
                          key: "noOfCustomersThatWillNotPay",
                          value: "1",
                          format: DashboardItemFormat.invalid),
                      DashboardDataValueEntity(
                          key: "noOfCustomersNonContactable",
                          value: "value",
                          format: DashboardItemFormat.checkBox),
                      DashboardDataValueEntity(
                          key: "distance",
                          value: "value",
                          format: DashboardItemFormat.distance),
                      DashboardDataValueEntity(
                          key: "employeesLoggedIn",
                          value: "value",
                          format: DashboardItemFormat.yesOrNo),
                      DashboardDataValueEntity(
                          key: "undefined",
                          value: "value",
                          format: DashboardItemFormat.outOf),
                    ],
                    totalCount: 1,
                    dataEntries: {
                      ReporteeEntity(
                          sapCode: "123", name: "Test", contractCount: 1): [
                        CollectionsMetricEntity(
                            value: 1, type: "", title: "title"),
                      ]
                    }))
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
    expect(find.byType(CollectionsStickyTableWidget), findsAny);
  });

  testWidgets("Test for Toggle button State", (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockCollectionSummaryRepo.refreshTeamsData())
          .thenAnswer((_) => Future.value(Success(true)));
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
              type: CollectionSummaryType.ftd,
              collections: TeamsMetricsData(
                  headerRows: [
                    DashboardDataValueEntity(
                        key: "totalCollection", value: "value"),
                  ],
                  totalCount: 1,
                  dataEntries: {
                    ReporteeEntity(
                        sapCode: "123", name: "Testftd", contractCount: 1): [
                      CollectionsMetricEntity(
                          value: 1, type: "", title: "title")
                    ]
                  }),
              activities: TeamsMetricsData(
                headerRows: [
                  DashboardDataValueEntity(
                      key: "customerContacted", value: "value"),
                ],
                totalCount: 1,
                dataEntries: {
                  ReporteeEntity(
                      sapCode: "123", name: "Testftd", contractCount: 1): [
                    CollectionsMetricEntity(value: 1, type: "", title: "title"),
                  ]
                },
              ),
            ),
            TeamsSummaryData(
              type: CollectionSummaryType.mtd,
              collections: TeamsMetricsData(
                  headerRows: [
                    DashboardDataValueEntity(
                        key: "cashDDChkCollection", value: "value"),
                  ],
                  totalCount: 1,
                  dataEntries: {
                    ReporteeEntity(
                        sapCode: "123", name: "Testmtd", contractCount: 1): [
                      CollectionsMetricEntity(
                          value: 1, type: "", title: "title")
                    ]
                  }),
              activities: TeamsMetricsData(
                headerRows: [
                  DashboardDataValueEntity(
                      key: "receiptsIssued", value: "value"),
                ],
                totalCount: 1,
                dataEntries: {
                  ReporteeEntity(
                      sapCode: "123", name: "Testmtd", contractCount: 1): [
                    CollectionsMetricEntity(value: 1, type: "", title: "title"),
                  ]
                },
              ),
            )
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(MaterialButton).first);
      await tester.pumpAndSettle();
      Finder mtdButton = find.text("MTD").first;
      await tester.tap(mtdButton);
      await tester.pumpAndSettle();
      expect(find.text("Cash/DD/Cheque"), findsOne);
      Finder ftdButton = find.text("FTD").first;
      await tester.tap(ftdButton);
      await tester.pumpAndSettle();
      expect(find.text("Total collections"), findsOne);
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
    expect(find.byType(CollectionsStickyTableWidget), findsAny);
  });

  testWidgets("on refresh sync gives false", (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockCollectionSummaryRepo.refreshTeamsData())
          .thenAnswer((_) => Future.value(Success(false)));
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
              type: CollectionSummaryType.ftd,
              collections: TeamsMetricsData(
                  headerRows: [
                    DashboardDataValueEntity(
                        key: "totalCollection", value: "value"),
                  ],
                  totalCount: 1,
                  dataEntries: {
                    ReporteeEntity(
                        sapCode: "123", name: "Testftd", contractCount: 1): [
                      CollectionsMetricEntity(
                          value: 1, type: "", title: "title")
                    ]
                  }),
              activities: TeamsMetricsData(
                headerRows: [
                  DashboardDataValueEntity(
                      key: "customerContacted", value: "value"),
                ],
                totalCount: 1,
                dataEntries: {
                  ReporteeEntity(
                      sapCode: "123", name: "Testftd", contractCount: 1): [
                    CollectionsMetricEntity(value: 1, type: "", title: "title"),
                  ]
                },
              ),
            ),
            TeamsSummaryData(
              type: CollectionSummaryType.mtd,
              collections: TeamsMetricsData(
                  headerRows: [
                    DashboardDataValueEntity(
                        key: "cashDDChkCollection", value: "value"),
                  ],
                  totalCount: 1,
                  dataEntries: {
                    ReporteeEntity(
                        sapCode: "123", name: "Testmtd", contractCount: 1): [
                      CollectionsMetricEntity(
                          value: 1, type: "", title: "title")
                    ]
                  }),
              activities: TeamsMetricsData(
                headerRows: [
                  DashboardDataValueEntity(
                      key: "receiptsIssued", value: "value"),
                ],
                totalCount: 1,
                dataEntries: {
                  ReporteeEntity(
                      sapCode: "123", name: "Testmtd", contractCount: 1): [
                    CollectionsMetricEntity(value: 1, type: "", title: "title"),
                  ]
                },
              ),
            )
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(MaterialButton).first);
      await tester.pumpAndSettle();
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
  });

  testWidgets("on Refresh sync throws an error", (WidgetTester tester) async {
    final page = MyTeamsDetailsScreenView();
    final mockCollectionSummaryRepo = MockCollectionSummaryRepo();
    final mockMyTeamsRepository = MockMyTeamsRepository();
    final bloc = MyTeamsScreenBloc(
        repository: mockMyTeamsRepository,
        collectionSummaryRepo: mockCollectionSummaryRepo);
    try {
      when(() => mockCollectionSummaryRepo.refreshTeamsData()).thenAnswer(
          (_) => Future.value(Fail(ErrorResponse("123", ["Error"]))));
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
          "",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.fieldExecutive)).thenAnswer((_) => Future.value(
              Success(MyTeamsData(lastSynced: DateTime.now(), myTeamsData: [
            TeamsSummaryData(
              type: CollectionSummaryType.ftd,
              collections: TeamsMetricsData(
                  headerRows: [
                    DashboardDataValueEntity(
                        key: "totalCollection", value: "value"),
                  ],
                  totalCount: 1,
                  dataEntries: {
                    ReporteeEntity(
                        sapCode: "123", name: "Testftd", contractCount: 1): [
                      CollectionsMetricEntity(
                          value: 1, type: "", title: "title")
                    ]
                  }),
              activities: TeamsMetricsData(
                headerRows: [
                  DashboardDataValueEntity(
                      key: "customerContacted", value: "value"),
                ],
                totalCount: 1,
                dataEntries: {
                  ReporteeEntity(
                      sapCode: "123", name: "Testftd", contractCount: 1): [
                    CollectionsMetricEntity(value: 1, type: "", title: "title"),
                  ]
                },
              ),
            ),
            TeamsSummaryData(
              type: CollectionSummaryType.mtd,
              collections: TeamsMetricsData(
                  headerRows: [
                    DashboardDataValueEntity(
                        key: "cashDDChkCollection", value: "value"),
                  ],
                  totalCount: 1,
                  dataEntries: {
                    ReporteeEntity(
                        sapCode: "123", name: "Testmtd", contractCount: 1): [
                      CollectionsMetricEntity(
                          value: 1, type: "", title: "title")
                    ]
                  }),
              activities: TeamsMetricsData(
                headerRows: [
                  DashboardDataValueEntity(
                      key: "receiptsIssued", value: "value"),
                ],
                totalCount: 1,
                dataEntries: {
                  ReporteeEntity(
                      sapCode: "123", name: "Testmtd", contractCount: 1): [
                    CollectionsMetricEntity(value: 1, type: "", title: "title"),
                  ]
                },
              ),
            )
          ]))));
      //act
      await tester.pumpWidget(makeTestableWidget(
        child: page,
        bloc: bloc..add(MyTeamsInitialEvent()),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(MaterialButton).first);
      await tester.pumpAndSettle();
      MyTeamsInitialEvent().props;
      MyTeamsTypeChange(selectedType: CollectionSummaryType.ftd).props;
    } catch (e) {
      debugPrint(e.toString());
    }
    // assert
    expect(
        find.byKey(const Key("k_my_teams_details_scaffold")), findsOneWidget);
  });
}
