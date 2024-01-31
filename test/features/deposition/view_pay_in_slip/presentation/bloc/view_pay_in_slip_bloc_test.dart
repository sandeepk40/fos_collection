import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/datasource/remote/view_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/repository_imp/view_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockViewPayInSlipApi extends Mock implements ViewPayInSlipApi {
  MockViewPayInSlipApi(MockDio mockDio);
}

class MockViewPayInSlipRepositoryImpl extends Mock
    implements ViewPayInSlipRepositoryImpl {
  MockViewPayInSlipRepositoryImpl(
    MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
    MockViewPayInSlipApi mockViewPayInSlipApi,
  );
}

class MockDio extends Mock implements Dio {}

void main() {
  late ViewPayInSlipBloc viewPayInSlipBloc;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockViewPayInSlipApi mockViewPayInSlipApi;
  late MockDio mockDio;
  late MockViewPayInSlipRepositoryImpl mockViewPayInSlipRepositoryImpl;
  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockViewPayInSlipApi = MockViewPayInSlipApi(mockDio),
        mockViewPayInSlipRepositoryImpl = MockViewPayInSlipRepositoryImpl(
          mockNetworkConnectivityInfo,
          mockViewPayInSlipApi,
        ),
        viewPayInSlipBloc = ViewPayInSlipBloc(mockViewPayInSlipRepositoryImpl)
      });

  List<ViewPayInSlipEntity> listViewPayInSlipEntity = [
    ViewPayInSlipEntity(
      payInSlipNo: "75628889423937490",
      status: ViewPayInSlipType.pending.text,
      statusType: ViewPayInSlipType.pending,
      statusColor: ViewPayInSlipType.pending.color,
      totalAmount: 50000,
      pisCreationDate: "2023-04-01",
      pisUpdatedDate: "2023-04-05",
      placeOfDeposit: "HDFC - CA - 002323223",
    ),
    ViewPayInSlipEntity(
      payInSlipNo: "76738889423937877",
      status: ViewPayInSlipType.completed.text,
      statusType: ViewPayInSlipType.completed,
      statusColor: ViewPayInSlipType.completed.color,
      totalAmount: 88000,
      pisCreationDate: "2024-01-01",
      pisUpdatedDate: "2024-01-05",
      placeOfDeposit: "KOTAK - CA - 002323223",
      reason: "",
    ),
  ];

  List<ViewPayInSlipEntity> pendingViewPayInSlipEntity = [
    ViewPayInSlipEntity(
      payInSlipNo: "75628889423937490",
      status: ViewPayInSlipType.pending.text,
      statusType: ViewPayInSlipType.pending,
      statusColor: ViewPayInSlipType.pending.color,
      totalAmount: 50000,
      pisCreationDate: "2023-04-01",
      pisUpdatedDate: "2023-04-05",
      placeOfDeposit: "HDFC - CA - 002323223",
    ),
  ];

  Map<ViewPayInSlipType, int> getPisTypeCount() {
    final Map<ViewPayInSlipType, int> pisTypeCount = {};
    for (var pisType in ViewPayInSlipType.values) {
      pisTypeCount[pisType] = (pisType == ViewPayInSlipType.all
              ? listViewPayInSlipEntity
              : listViewPayInSlipEntity
                  .where((e) => e.statusType == pisType)
                  .toList())
          .length;
    }
    return pisTypeCount;
  }

  group("View Pay In Slip Bloc Testing", () {
    test(
        "emits ViewPayInSlipLoadedState when GetViewPaySlipEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(
              Success(ViewPayInSlipDataEntity(listViewPayInSlipEntity))));
      // Act
      viewPayInSlipBloc.add(GetViewPaySlipEvent());
      await untilCalled(
          () => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips());
      // Assert
      verify(() => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips());
    });

    test("emits ViewPayInSlipLoadedState when GetViewPaySlipEvent is added",
        () async {
      // Arrange
      when(() => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(
              Success(ViewPayInSlipDataEntity(listViewPayInSlipEntity))));

      //assert Later
      final expectedStates = [
        ViewPayInSlipInitialState(),
        ViewPayInSlipLoadedState(listViewPayInSlipEntity, getPisTypeCount()),
      ];
      expectLater(viewPayInSlipBloc.stream, emitsInOrder(expectedStates));

      // Act
      viewPayInSlipBloc.add(GetViewPaySlipEvent());
      await untilCalled(
          () => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips());
    });

    test(
        "emits ViewPayInSlipFailedState when GetViewPaySlipEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));

      // Assert Later
      final expectedStates = [
        ViewPayInSlipInitialState(),
        ViewPayInSlipFailedState("Error"),
      ];
      expectLater(viewPayInSlipBloc.stream, emitsInOrder(expectedStates));

      // Act
      viewPayInSlipBloc.add(GetViewPaySlipEvent());
      await untilCalled(
          () => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips());
    });

    test(
        "emits ViewPayInSlipLoadedState when OnTapFliterViewPaySlipTypeEvent triggered with Pending type",
        () async {
      // Arrange
      when(() => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(
              Success(ViewPayInSlipDataEntity(listViewPayInSlipEntity))));

      //assert Later
      final expectedStates = [
        ViewPayInSlipInitialState(),
        ViewPayInSlipLoadedState(listViewPayInSlipEntity, getPisTypeCount()),
        ViewPayInSlipInitialState(),
        ViewPayInSlipLoadedState(pendingViewPayInSlipEntity, getPisTypeCount()),
      ];
      expectLater(viewPayInSlipBloc.stream, emitsInOrder(expectedStates));

      //action
      viewPayInSlipBloc.add(GetViewPaySlipEvent());
      await untilCalled(
          () => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips());
      viewPayInSlipBloc
          .add(OnTapFliterViewPaySlipTypeEvent(ViewPayInSlipType.pending));
    });

    test(
        "emits ViewPayInSlipLoadedState when OnTapFliterViewPaySlipTypeEvent triggered with All type",
        () async {
      // Arrange
      when(() => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips())
          .thenAnswer((_) => Future.value(
              Success(ViewPayInSlipDataEntity(listViewPayInSlipEntity))));

      //assert Later
      final expectedStates = [
        ViewPayInSlipInitialState(),
        ViewPayInSlipLoadedState(listViewPayInSlipEntity, getPisTypeCount()),
        ViewPayInSlipInitialState(),
        ViewPayInSlipLoadedState(listViewPayInSlipEntity, getPisTypeCount()),
      ];
      expectLater(viewPayInSlipBloc.stream, emitsInOrder(expectedStates));

      //action
      viewPayInSlipBloc.add(GetViewPaySlipEvent());
      await untilCalled(
          () => mockViewPayInSlipRepositoryImpl.fetchViewPayInSlips());
      viewPayInSlipBloc
          .add(OnTapFliterViewPaySlipTypeEvent(ViewPayInSlipType.all));
    });
  });
}
