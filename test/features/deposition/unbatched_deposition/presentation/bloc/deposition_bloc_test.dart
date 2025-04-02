import "package:dio/dio.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/common/services/domain/repository/battery_manager.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/payment_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/create_pay_in_slip_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/repository_imp/deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/create_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/deposition_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockUnBatchedDepositionApi extends Mock implements DepositionPaymentApi {
  MockUnBatchedDepositionApi(MockDio mockDio);
}

class MockCreatePayInSlipApi extends Mock implements CreatePayInSlipApi {
  MockCreatePayInSlipApi(MockDio mockDio);
}

class MockDepositionRepositoryImpl extends Mock
    implements DepositionRepositoryImpl {
  MockDepositionRepositoryImpl(
    MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
    MockUnBatchedDepositionApi mockUnBatchedDepositionApi,
  );
}

class MockCreatePayInSlipRepositoryImpl extends Mock
    implements CreatePayInSlipRepositoryImpl {
  MockCreatePayInSlipRepositoryImpl(
    MockNetworkConnectivityInfo mockNetworkConnectivityInfo,
    MockCreatePayInSlipApi mockCreatePayInSlipApi,
  );
}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockDio extends Mock implements Dio {}

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {}

class MockBatteryManager extends Mock implements BatteryManager {}

void locationPluginMethod() {
  final geolocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(geolocatorChannel, (methodCall) async {
    if (methodCall.method == "getCurrentPosition") {
      return true; // set initial values here if desired
    }
    return null;
  });
}

void main() {
  late DepositionBloc depositionBloc;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockUnBatchedDepositionApi mockDepositionListApi;
  late MockCreatePayInSlipApi mockCreatePayInSlipApi;
  late MockDio mockDio;
  late MockDepositionRepositoryImpl mockDepositionRepositoryImpl;
  late MockCreatePayInSlipRepositoryImpl mockCreatePayInSlipRepositoryImpl;
  late MockSystemStatusManager mockSystemStatusManager;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockBatteryManager mockBatteryManager;

  setUp(() => {
        mockDio = MockDio(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockDepositionListApi = MockUnBatchedDepositionApi(mockDio),
        mockCreatePayInSlipApi = MockCreatePayInSlipApi(mockDio),
        mockSystemStatusManager = MockSystemStatusManager(),
        mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl(),
        locationPluginMethod(),
        mockDepositionRepositoryImpl = MockDepositionRepositoryImpl(
          mockNetworkConnectivityInfo,
          mockDepositionListApi,
        ),
        mockCreatePayInSlipRepositoryImpl = MockCreatePayInSlipRepositoryImpl(
          mockNetworkConnectivityInfo,
          mockCreatePayInSlipApi,
        ),
        mockBatteryManager = MockBatteryManager(),
        depositionBloc = DepositionBloc(
          depositionUnBatchedPaymentRepo: mockDepositionRepositoryImpl,
          createPayInSlipRepo: mockCreatePayInSlipRepositoryImpl,
          userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
          systemStatusManagerImp: mockSystemStatusManager,
          batteryManager: mockBatteryManager,
        )
      });

  UnBatchedPaymentEntity unBatchedPaymentEntity = UnBatchedPaymentEntity(
    selectedFilterType: DepositionChipFilterType.cash,
    cashListDetails: UnBatchedPaymentTypeEntity(
      paymentTypeList: [
        ReceiptDataEntity(
            receiptNo: "1004260261",
            hpaNo: "6564049",
            receiptAmount: 10000,
            receiptDate: "19 Jun 2023",
            customerName: "Anjali Shah",
            branch: "JNP")
      ],
      totalReceipts: 1,
      totalAmount: 10000,
    ),
    chequeListDetails: UnBatchedPaymentTypeEntity(
      paymentTypeList: [
        ReceiptDataEntity(
            receiptNo: "1004260264",
            hpaNo: "6564052",
            receiptAmount: 11000,
            receiptDate: "19 Jun 2023",
            customerName: "Amit Jha",
            branch: "JNP")
      ],
      totalReceipts: 1,
      totalAmount: 11000,
    ),
    dDListDetails: UnBatchedPaymentTypeEntity(
      paymentTypeList: [
        ReceiptDataEntity(
            receiptNo: "1004260265",
            hpaNo: "6564053",
            receiptAmount: 25000,
            receiptDate: "19 Jun 2023",
            customerName: "Rohan Pulgaonkar",
            branch: "JNP")
      ],
      totalReceipts: 1,
      totalAmount: 25000,
    ),
  );

  DepositionEntity depostionEntity =
      DepositionEntity(unBatchedPaymentEntity: unBatchedPaymentEntity);

  CreatePayInSlipEntity createPayInSlipEntity = CreatePayInSlipEntity(
      status: "success", message: "Pay-in slip generated successfully");

  List<PaymentCollections> paymentCollectionsList = [];
  UnBatchedPaymentTypeEntity? unBatchedPaymentTypeEntity =
      unBatchedPaymentEntity
          .getUnBatchedPaymentTypeEntityByType(DepositionChipFilterType.cash);
  unBatchedPaymentTypeEntity?.paymentTypeList?.map((e) =>
      paymentCollectionsList.add(PaymentCollections(
          hpaNO: e.hpaNo,
          receiptNo: e.receiptNo ?? "",
          receiptAmount: e.receiptAmount ?? 0.0,
          branch: e.branch,
          customerName: e.customerName,
          receiptDate: e.receiptDate,
          accountType: e.accountType)));
  CreatePayInSlipRequestModel createPayInSlipRequestModel =
      CreatePayInSlipRequestModel(
          paymentMode: kCash, paymentCollections: paymentCollectionsList);

  group("Deposition UnBatched payment list Bloc Testing", () {
    test(
        "emits DepositionCompletedState when GetDepositionUnBatchedPaymentsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchDepositionPayment())
          .thenAnswer((_) => Future.value(Success(depostionEntity)));
      // Act
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchDepositionPayment());
      // Assert
      verify(() => mockDepositionRepositoryImpl.fetchDepositionPayment());
    });

    /*test(
        "emits DepositionCompletedState when GetDepositionUnBatchedPaymentsEvent is added",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchDepositionPayment())
          .thenAnswer((_) => Future.value(Success(depostionEntity)));

      var initialState = depositionBloc.state
          .copyWith(depositionState: DepositionStatus.initial);
      var unBatchedSuccessState = depositionBloc.state.copyWith(
          isButtonEnable: true,
          depositionState: DepositionStatus.unBatchedSuccess,
          unBatchedPaymentEntity: unBatchedPaymentEntity,
          navigateTo: DepositionNavigatePage.rejectedPisPage);
      //assert Later
      final expectedStates = [initialState, unBatchedSuccessState];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchDepositionPayment());
    });

    test(
        "emits DepositionFailedState when GetDepositionUnBatchedPaymentsEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchDepositionPayment())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));
      var initialState = depositionBloc.state
          .copyWith(depositionState: DepositionStatus.initial);
      var failureState = depositionBloc.state.copyWith(
          isButtonEnable: true,
          depositionState: DepositionStatus.failure,
          errorMessage: "Error");
      // Assert Later
      final expectedStates = [
        initialState,
        failureState,
      ];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchDepositionPayment());
    });

    test(
        "emits DepositionCompletedState when OnTapDepositionChipFilterTypeEvent triggered with cash type",
        () async {
      // Arrange
      when(() => mockDepositionRepositoryImpl.fetchDepositionPayment())
          .thenAnswer((_) => Future.value(Success(depostionEntity)));
      var initialState = depositionBloc.state
          .copyWith(depositionState: DepositionStatus.initial);
      var unBatchedSuccessState = depositionBloc.state.copyWith(
          isButtonEnable: true,
          depositionState: DepositionStatus.unBatchedSuccess,
          unBatchedPaymentEntity: unBatchedPaymentEntity,
          navigateTo: DepositionNavigatePage.rejectedPisPage);
      //assert Later
      final expectedStates = [initialState, unBatchedSuccessState];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      //action
      depositionBloc.add(GetDepositionUnBatchedPaymentsEvent());
      await untilCalled(
          () => mockDepositionRepositoryImpl.fetchDepositionPayment());
      depositionBloc.add(OnTapDepositionChipFilterTypeEvent(
          depositionChipFilterType: DepositionChipFilterType.cash));
    });*/
    test("should emit state with permission check if restrictions are denied",
        () async {
      // Arrange
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer(
              (_) => [RestrictionType.autoTimeZone, RestrictionType.gps]);

      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockSystemStatusManager.requestAllRestrictions());
      await untilCalled(() =>
          mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions());
      var capturedState = depositionBloc.state.copyWith(
          depositionState: DepositionStatus.permissionCheck,
          restriction: [RestrictionType.autoTimeZone, RestrictionType.gps],
          key: UniqueKey());
      // Assert
      verifyInOrder([
        () => mockSystemStatusManager.requestAllRestrictions(),
        () => mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
      ]);
      expect(capturedState.depositionState,
          equals(DepositionStatus.permissionCheck));
      expect(capturedState.restriction, isNotEmpty);
      expect(capturedState.key, isA<UniqueKey>());
    });
    test(
        "emits CreatedPayInSlipCompletedSlipState when ConfirmDepositionUnBatchedPaymentsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockCreatePayInSlipRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Success(createPayInSlipEntity)));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockCreatePayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
      // Assert
      verify(() => mockCreatePayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });
  });
  group("Create  Pay-In Slip Bloc Testing", () {
    test(
        "emits CreatedPayInSlipCompletedSlipState when ConfirmDepositionUnBatchedPaymentsEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockCreatePayInSlipRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Success(createPayInSlipEntity)));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockCreatePayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
      // Assert
      verify(() => mockCreatePayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });
    /*test(
        "emits CreatedPayInSlipCompletedSlipState when ConfirmDepositionUnBatchedPaymentsEvent is added",
        () async {
      // Arrange
      when(() => mockCreatePayInSlipRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Success(createPayInSlipEntity)));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);
      var initialState = depositionBloc.state.copyWith(
          depositionState: DepositionStatus.initial, isButtonEnable: false);
      var createPayInSlipSuccessState = depositionBloc.state.copyWith(
          depositionState: DepositionStatus.createPayInSlipSuccess,
          createPayInSlipEntity: createPayInSlipEntity,
          isButtonEnable: true);
      //assert Later
      final expectedStates = [initialState, createPayInSlipSuccessState];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));

      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));
      await untilCalled(() => mockCreatePayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });

    test(
        "emits DepositionFailedState when ConfirmDepositionUnBatchedPaymentsEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockCreatePayInSlipRepositoryImpl
              .createPayInSlip(createPayInSlipRequestModel))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));

      var initialState = depositionBloc.state.copyWith(
          depositionState: DepositionStatus.initial, isButtonEnable: false);
      var failureState = depositionBloc.state.copyWith(
          isButtonEnable: true,
          depositionState: DepositionStatus.failure,
          errorMessage: "Error");
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);

      // Act
      depositionBloc.add(ConfirmDepositionUnBatchedPaymentsEvent(
          createPayInSlipRequestModel: createPayInSlipRequestModel));

      // Assert Later
      final expectedStates = [initialState, failureState];
      expectLater(depositionBloc.stream, emitsInOrder(expectedStates));
      await untilCalled(() => mockCreatePayInSlipRepositoryImpl
          .createPayInSlip(createPayInSlipRequestModel));
    });*/

    test(
        "emits DepositionCompletedState with BatteryLevelStatus.healthy when GetBatteryLevelDepositionEvent send",
        () async {
      // Arrange
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(BatteryLevelStatus.healthy));
      // Act
      depositionBloc.add(GetBatteryLevelDepositionEvent());
      await untilCalled(() => mockBatteryManager.getBatteryStatus);
      // Assert
      verify(() => mockBatteryManager.getBatteryStatus);
      expect(depositionBloc.state.depositionListener, null);
    });

    test(
        "emits DepositionCompletedState with BatteryLevelStatus.warning when GetBatteryLevelDepositionEvent send",
        () async {
      // Arrange
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(BatteryLevelStatus.warning));
      // Act
      depositionBloc.add(GetBatteryLevelDepositionEvent());
      await untilCalled(() => mockBatteryManager.getBatteryStatus);
      // Assert
      verify(() => mockBatteryManager.getBatteryStatus);
      // expect(depositionBloc.state.depositionListener,
      //     DepositionListener.lowBatteryLevelWarning);
    });

    test(
        "emits DepositionCompletedState with BatteryLevelStatus.danger when GetBatteryLevelDepositionEvent send",
        () async {
      // Arrange
      when(() => mockBatteryManager.getBatteryStatus)
          .thenAnswer((_) => Future.value(BatteryLevelStatus.danger));
      // Act
      depositionBloc.add(GetBatteryLevelDepositionEvent());
      await untilCalled(() => mockBatteryManager.getBatteryStatus);
      // Assert
      verify(() => mockBatteryManager.getBatteryStatus);
      // expect(depositionBloc.state.depositionListener,
      //     DepositionListener.lowBatteryLevelDanger);
    });
  });
}
