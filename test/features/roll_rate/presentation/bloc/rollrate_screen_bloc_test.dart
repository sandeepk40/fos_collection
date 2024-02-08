import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/roll_rate/data/datasource/remote/roll_rate_api.dart";
import "package:fos_collection/features/roll_rate/domain/entities/roll_rate_entity.dart";
import "package:fos_collection/features/roll_rate/domain/repository/roll_rate_repository.dart";
import "package:fos_collection/features/roll_rate/presentation/bloc/roll_rate_bloc.dart";
import "package:fos_collection/features/roll_rate/presentation/bloc/roll_rate_event.dart";
import "package:fos_collection/features/roll_rate/presentation/bloc/roll_rate_state.dart";
import "package:mocktail/mocktail.dart";
import "package:collection/collection.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

class MockRollRateApi extends Mock implements RollRateApi {
  MockRollRateApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

class MockRollRateRepository extends Mock implements RollRateRepository {}

void main() {
  late RollRateScreenBloc rollRateScreenBloc;
  late MockRollRateApi mockRollRateApi;
  late MockDio mockDio;
  late MockRollRateRepository mockRollRateRepository;

  setUp(() => {
        mockDio = MockDio(),
        mockRollRateApi = MockRollRateApi(mockDio),
        mockRollRateRepository = MockRollRateRepository(),
        rollRateScreenBloc =
            RollRateScreenBloc(roleRateRepository: mockRollRateRepository)
      });

  List<RollRateEntity> rollRateEntity = [
    RollRateEntity(
        parameter: "Forward flow",
        noOfContracts: 4,
        ageing: "1",
        percentage: 10.12),
    RollRateEntity(
        parameter: "Stabilized",
        noOfContracts: 5,
        ageing: "2",
        percentage: 20.12),
    RollRateEntity(
        parameter: "Rollback",
        noOfContracts: 1,
        ageing: "3",
        percentage: 30.12),
    RollRateEntity(
        parameter: "Normal flow",
        noOfContracts: 8,
        ageing: "3",
        percentage: 40.12),
  ];

  Map<String, List<RollRateEntity>> rollRateSuccessEntity1 = {
    "1": rollRateEntity
  };

  group("RollRate Bloc Testing", () {
    test(
        "emits RollRateCompletedState when RollRateInitialEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockRollRateRepository.fetchRollRateData())
          .thenAnswer((_) => Future.value(Success(rollRateSuccessEntity1)));
      // Act
      rollRateScreenBloc.add(RollRateInitialEvent());
      await untilCalled(() => mockRollRateRepository.fetchRollRateData());
      // Assert
      verify(() => mockRollRateRepository.fetchRollRateData());
    });

    test("emits RollRateCompletedState when RollRateInitialEvent is added",
        () async {
      // Arrange
      when(() => mockRollRateRepository.fetchRollRateData())
          .thenAnswer((_) => Future.value(Success(rollRateSuccessEntity1)));

      var loadingState =
          rollRateScreenBloc.state.copyWith(status: RollRateStatus.loading);
      var rollRateSuccessState = rollRateScreenBloc.state.copyWith(
          filtersChipList: rollRateSuccessEntity1.keys.toList(),
          selectedFilter: rollRateSuccessEntity1.keys.firstOrNull,
          data: rollRateSuccessEntity1,
          filteredData: rollRateEntity,
          status: RollRateStatus.success);
      //assert Later
      final expectedStates = [loadingState, rollRateSuccessState];
      expectLater(rollRateScreenBloc.stream, emitsInOrder(expectedStates));

      // Act
      rollRateScreenBloc.add(RollRateInitialEvent());
      await untilCalled(() => mockRollRateRepository.fetchRollRateData());
    });

    test(
        "emits RollRateFailedState when RollRateInitialEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockRollRateRepository.fetchRollRateData())
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));
      var loadingState =
          rollRateScreenBloc.state.copyWith(status: RollRateStatus.loading);
      var failureState = rollRateScreenBloc.state
          .copyWith(status: RollRateStatus.failure, errorMessage: "Error");
      // Assert Later
      final expectedStates = [
        loadingState,
        failureState,
      ];
      expectLater(rollRateScreenBloc.stream, emitsInOrder(expectedStates));

      // Act
      rollRateScreenBloc.add(RollRateInitialEvent());
      await untilCalled(() => mockRollRateRepository.fetchRollRateData());
    });

    test("emits RollRateTapState when RollRateFilterTapEvent is added",
        () async {
      var rollRateFilterState = rollRateScreenBloc.state
          .copyWith(selectedFilter: "1", filteredData: []);
      //assert Later
      final expectedStates = [rollRateFilterState];
      expectLater(rollRateScreenBloc.stream, emitsInOrder(expectedStates));

      // Act
      rollRateScreenBloc.add(RollRateFilterTapEvent(filterText: "1"));
    });
  });
}
