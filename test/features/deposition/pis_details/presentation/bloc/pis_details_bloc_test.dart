import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/bank_branch_ack_pis_entity.dart";
import "package:fos_collection/features/deposition/pis_details/data/datasource/remote/pis_details_api.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_request_model.dart";
import "package:fos_collection/features/deposition/pis_details/data/repository_imp/pis_details_repository_impl.dart";
import "package:fos_collection/features/deposition/pis_details/domain/entities/pis_details_entity.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_bloc.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_state.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockPISDetailsApi extends Mock implements PISDetailsApi {
  MockPISDetailsApi(MockDio mockDio);
}

class MockPISDetailsRepositoryImpl extends Mock
    implements PISDetailsRepositoryImpl {
  MockPISDetailsRepositoryImpl(
    MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
    MockPISDetailsApi mockPISDetailsApi,
  );
}

class MockDio extends Mock implements Dio {}

void main() {
  late PISDetailsBloc pisDetailsBloc;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockPISDetailsApi mockPISDetailsApi;
  late MockDio mockDio;
  late MockPISDetailsRepositoryImpl mockPISDetailsRepositoryImpl;
  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockPISDetailsApi = MockPISDetailsApi(mockDio),
        mockPISDetailsRepositoryImpl = MockPISDetailsRepositoryImpl(
          mockNetworkConnectivityInfo,
          mockPISDetailsApi,
        ),
        pisDetailsBloc = PISDetailsBloc(mockPISDetailsRepositoryImpl)
      });

  PISDetailsEntity pisDetailsEntity = PISDetailsEntity(
      placeOfDeposit: "Bank",
      branchOfDeposit: "HDFC - CA - 57500000466620",
      pisCreationDate: "24 May 2023",
      payInSlipNo: "75628889423176129",
      listAckPisEntity: [
        AckPisEntity(acknowledgementSlipName: "", acknowledgementSlip: ""),
      ],
      totalAmount: 20000,
      paymentMode: "cash",
      status: "completed",
      receiptDataEntity: [
        ReceiptDataEntity(
            accountType: "FINNONE",
            receiptDate: "24 May 2023",
            customerName: "Rohan Pulgaonkar",
            branch: "JNP",
            receiptAmount: 20000,
            receiptNo: "1004260265",
            hpaNo: "6564053",
            status: "PENDING"),
      ]);

  PISDetailsRequestModel pisDetailsRequestModel =
      PISDetailsRequestModel(payInSlipNo: "75628889423176129");

  group("Pay In Slip Details Bloc Testing", () {
    test(
        "emits PISDetailsState when GetPISDetailsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel: pisDetailsRequestModel))
          .thenAnswer((_) => Future.value(Success(pisDetailsEntity)));
      // Act
      pisDetailsBloc.add(
          GetPISDetailsEvent(pisDetailsRequestModel: pisDetailsRequestModel));
      await untilCalled(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
          pisDetailsRequestModel: pisDetailsRequestModel));
      // Assert
      verify(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
          pisDetailsRequestModel: pisDetailsRequestModel));
    });

    test("emits Success State when GetPISDetailsEvent is added", () async {
      // Arrange
      when(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel: pisDetailsRequestModel))
          .thenAnswer((_) => Future.value(Success(pisDetailsEntity)));

      var initialState = pisDetailsBloc.state
          .copyWith(pisDetailsState: PISDetailsStatus.initial);
      var unBatchedSuccessState = pisDetailsBloc.state.copyWith(
          pisDetailsState: PISDetailsStatus.success,
          pisDetailsEntity: pisDetailsEntity);
      //assert Later
      final expectedStates = [initialState, unBatchedSuccessState];
      expectLater(pisDetailsBloc.stream, emitsInOrder(expectedStates));

      // Act
      pisDetailsBloc.add(
          GetPISDetailsEvent(pisDetailsRequestModel: pisDetailsRequestModel));
      await untilCalled(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
          pisDetailsRequestModel: pisDetailsRequestModel));
    });

    test("emits Failure State when GetPISDetailsEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
              pisDetailsRequestModel: pisDetailsRequestModel))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));
      var initialState = pisDetailsBloc.state
          .copyWith(pisDetailsState: PISDetailsStatus.initial);
      var failureState = pisDetailsBloc.state.copyWith(
          pisDetailsState: PISDetailsStatus.failure, errorMessage: "Error");
      // Assert Later
      final expectedStates = [
        initialState,
        failureState,
      ];
      expectLater(pisDetailsBloc.stream, emitsInOrder(expectedStates));

      // Act
      pisDetailsBloc.add(
          GetPISDetailsEvent(pisDetailsRequestModel: pisDetailsRequestModel));
      await untilCalled(() => mockPISDetailsRepositoryImpl.fetchPISDetails(
          pisDetailsRequestModel: pisDetailsRequestModel));
    });
  });
}
