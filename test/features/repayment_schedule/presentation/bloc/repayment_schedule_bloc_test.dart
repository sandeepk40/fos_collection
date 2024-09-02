import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/model/repayment_schedule_request_model.dart";
import "package:fos_collection/features/accounts/repayment_schedule/domain/entities/repayment_schedule_entity.dart";
import "package:fos_collection/features/accounts/repayment_schedule/domain/entities/repayment_schedule_list_entity.dart";
import "package:fos_collection/features/accounts/repayment_schedule/domain/repositories/repayment_schedule_repository.dart";
import "package:fos_collection/features/accounts/repayment_schedule/presentation/bloc/repayment_schedule_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

class MockRepaymentScheduleRepository extends Mock
    implements RepaymentScheduleRepository {}

void main() {
  late RepaymentScheduleRepository mockRepaymentScheduleRepository;
  late RepaymentScheduleBloc repaymentScheduleBloc;
  late RepaymentScheduleListEntity repaymentScheduleListEntity;

  RepaymentScheduleRequestModel repaymentScheduleRequestModel =
      RepaymentScheduleRequestModel(hpaNumber: "12345");

  setUp(() {
    mockRepaymentScheduleRepository = MockRepaymentScheduleRepository();

    repaymentScheduleBloc = RepaymentScheduleBloc(
      repaymentScheduleRepo: mockRepaymentScheduleRepository,
    );

    repaymentScheduleListEntity = RepaymentScheduleListEntity(
      repaymentScheduleEntity: [
        RepaymentScheduleEntity(
          installmentAmount: 12,
          installmentDate: "10 May 2024",
          installmentNo: 1,
        )
      ],
    );
  });

  tearDown(() {
    repaymentScheduleBloc.close();
  });

  group(
    "AccountDetailsBloc",
    () {
      test("Verify when GetRepaymentScheduleEvent is added", () async {
        when(() => mockRepaymentScheduleRepository.fetchRepaymentSchedule(
                repaymentScheduleRequestModel: repaymentScheduleRequestModel))
            .thenAnswer((_) => Future.value(
                  Success(repaymentScheduleListEntity),
                ));
        repaymentScheduleBloc.add(GetRepaymentScheduleEvent(
            repaymentScheduleRequestModel: repaymentScheduleRequestModel));
        await untilCalled(() =>
            mockRepaymentScheduleRepository.fetchRepaymentSchedule(
                repaymentScheduleRequestModel: repaymentScheduleRequestModel));
        verify(() => mockRepaymentScheduleRepository.fetchRepaymentSchedule(
            repaymentScheduleRequestModel: repaymentScheduleRequestModel));
      });

      test("emits AccountDetailsDataState when GetAccountDetailsEvent is added",
          () async {
        when(() => mockRepaymentScheduleRepository.fetchRepaymentSchedule(
                repaymentScheduleRequestModel: repaymentScheduleRequestModel))
            .thenAnswer((_) => Future.value(
                  Success(repaymentScheduleListEntity),
                ));

        repaymentScheduleBloc.add(GetRepaymentScheduleEvent(
            repaymentScheduleRequestModel: repaymentScheduleRequestModel));
        final expectedStates = [
          repaymentScheduleBloc.state.copyWith(
            status: RepaymentScheduleStatus.loading,
          ),
          repaymentScheduleBloc.state.copyWith(
              status: RepaymentScheduleStatus.repaymentScheduleAPISuccess,
              repaymentScheduleEntityList: repaymentScheduleListEntity),
        ];
        expectLater(repaymentScheduleBloc.stream, emitsInOrder(expectedStates));
      });

      test(
        "emits AccountDetailsDataState when GetAccountDetailsEvent is added",
        () async {
          when(() => mockRepaymentScheduleRepository.fetchRepaymentSchedule(
                  repaymentScheduleRequestModel: repaymentScheduleRequestModel))
              .thenAnswer((_) => Future.value(
                    Fail(ErrorResponse("failure", [""])),
                  ));
          repaymentScheduleBloc.add(GetRepaymentScheduleEvent(
              repaymentScheduleRequestModel: repaymentScheduleRequestModel));
          final expectedStates = [
            repaymentScheduleBloc.state.copyWith(
              status: RepaymentScheduleStatus.loading,
            ),
            repaymentScheduleBloc.state.copyWith(
                errorMessage: "",
                status: RepaymentScheduleStatus.repaymentScheduleAPIFailure),
          ];
          expectLater(
              repaymentScheduleBloc.stream, emitsInOrder(expectedStates));
        },
      );
    },
  );
}
