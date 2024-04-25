import "package:collection/collection.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "package:fos_collection/features/common/collection_summary/domain/repo/collection_summary_repo.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/my_teams/domain/entities/my_teams_data.dart";
import "package:fos_collection/features/my_teams/domain/repositories/my_teams_repository.dart";
import "package:fos_collection/features/my_teams/presentation/bloc/my_teams_bloc.dart";
import "package:fos_collection/features/my_teams/presentation/bloc/my_teams_details_state.dart";
import "package:fos_collection/features/my_teams/presentation/bloc/my_teams_event.dart";
import "package:fos_collection/features/roll_rate/data/datasource/remote/roll_rate_api.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../mock_data_my_teams.dart";

class MockRollRateApi extends Mock implements RollRateApi {
  MockRollRateApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

class MockMyTeamsRepository extends Mock implements MyTeamsRepository {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockCollectionSummaryRepo extends Mock implements CollectionSummaryRepo {}

void main() {
  late MyTeamsScreenBloc screenBloc;
  late MockMyTeamsRepository mockMyTeamsRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockCollectionSummaryRepo mockCollectionSummaryRepo;

  setUp(() => {
        mockMyTeamsRepository = MockMyTeamsRepository(),
        mockUserInfoRepository = MockUserInfoRepository(),
        mockCollectionSummaryRepo = MockCollectionSummaryRepo(),
        screenBloc = MyTeamsScreenBloc(
          repository: mockMyTeamsRepository,
          collectionSummaryRepo: mockCollectionSummaryRepo,
          userInfoRepository: mockUserInfoRepository,
        ),
        when(() => mockUserInfoRepository.getUserInfo())
            .thenAnswer((_) => Future.value(UserInfoEntity(
                  name: userInfoEntity.name,
                  branchCode: "",
                  designationCode: userInfoEntity.designationCode,
                  emailId: userInfoEntity.emailId,
                  mobileNo: userInfoEntity.mobileNo,
                  empCode: userInfoEntity.empCode,
                  userRole: userInfoEntity.userRole,
                  userType: userInfoEntity.userType,
                ))),
      });

  MyTeamsData myTeamsDataSuccess = MyTeamsData();

  group("My Teams Bloc Testing", () {
    test(
        "emits MyTeamsState when MyTeamsInitialEvent is added and verify function called",
        () async {
      // Arrange
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
            userInfoEntity.empCode.toString(),
            userInfoEntity.userType!,
            userInfoEntity.userRole!,
            userInfoEntity.userAccessType!,
          )).thenAnswer((_) => Future.value(Success(myTeamsDataSuccess)));

      // Act
      screenBloc.add(MyTeamsInitialEvent());
      await untilCalled(() => mockMyTeamsRepository.getMyTeamsDetails(
            userInfoEntity.empCode.toString(),
            userInfoEntity.userType!,
            userInfoEntity.userRole!,
            userInfoEntity.userAccessType!,
          ));
      // Assert
      verify(() => mockMyTeamsRepository.getMyTeamsDetails(
            userInfoEntity.empCode.toString(),
            userInfoEntity.userType!,
            userInfoEntity.userRole!,
            userInfoEntity.userAccessType!,
          ));
    });

    test("emits MyTeamsState when MyTeamsInitialEvent is added", () async {
      // Arrange
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
            userInfoEntity.empCode.toString(),
            userInfoEntity.userType!,
            userInfoEntity.userRole!,
            userInfoEntity.userAccessType!,
          )).thenAnswer((_) => Future.value(Success(myTeamsDataSuccess)));

      var loadingState =
          screenBloc.state.copyWith(status: MyTeamsStatus.loading);
      final defaultSelected =
          myTeamsDataSuccess.myTeamsData.firstOrNull?.type ??
              CollectionSummaryType.undefined;
      var successState = screenBloc.state.copyWith(
        teamsData: myTeamsDataSuccess,
        newSelected: defaultSelected,
        selectedData: myTeamsDataSuccess.myTeamsData
            .firstWhereOrNull((element) => element.type == defaultSelected),
        status: MyTeamsStatus.success,
      );
      //assert Later
      final expectedStates = [loadingState, successState];
      expectLater(screenBloc.stream, emitsInOrder(expectedStates));

      // Act
      screenBloc.add(MyTeamsInitialEvent());
      await untilCalled(() => mockMyTeamsRepository.getMyTeamsDetails(
            userInfoEntity.empCode.toString(),
            userInfoEntity.userType!,
            userInfoEntity.userRole!,
            userInfoEntity.userAccessType!,
          ));
    });

    test("emits MyTeamsState when MyTeamsInitialEvent is added and Failed",
        () async {
      // Arrange
      when(() => mockMyTeamsRepository.getMyTeamsDetails(
                userInfoEntity.empCode.toString(),
                userInfoEntity.userType!,
                userInfoEntity.userRole!,
                userInfoEntity.userAccessType!,
              ))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", ["Error"]))));
      var loadingState =
          screenBloc.state.copyWith(status: MyTeamsStatus.loading);
      var failureState = screenBloc.state
          .copyWith(status: MyTeamsStatus.failure, errorMessage: "Error");
      // Assert Later
      final expectedStates = [
        loadingState,
        failureState,
      ];
      expectLater(screenBloc.stream, emitsInOrder(expectedStates));

      // Act
      screenBloc.add(MyTeamsInitialEvent());
      await untilCalled(() => mockMyTeamsRepository.getMyTeamsDetails(
            userInfoEntity.empCode.toString(),
            userInfoEntity.userType!,
            userInfoEntity.userRole!,
            userInfoEntity.userAccessType!,
          ));
    });
  });
}
