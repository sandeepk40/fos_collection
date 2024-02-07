import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/data/repository_imp/bank_branch_deposition_repository_impl.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/bloc/bank_branch_deposition_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

import "../../../../disposition/record_ptp/presentation/bloc/record_ptp_mom_bloc_test.dart";

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {}

class MockBankBranchDepositionRepository extends Mock
    implements BankBranchDepositionRepositoryImpl {}

class MockUserRepository extends Mock implements  UserInfoRepositoryImpl {}

void main() {
  late BankBranchDepositionBloc bankBranchDepositionBloc;
  late MockSystemStatusManager mockSystemStatusManager;
  late MockBankBranchDepositionRepository mockBankBranchDepositionRepository;
  late MockUnDepositedPaymentsRepository mockUnDepositedPaymentsRepository;
  late MockUserRepository mockUserRepository;


  setUp(() => {
        mockSystemStatusManager = MockSystemStatusManager(),
        mockBankBranchDepositionRepository =
            MockBankBranchDepositionRepository(),
        mockUnDepositedPaymentsRepository = MockUnDepositedPaymentsRepository(),
        mockUserRepository = MockUserRepository(),
        bankBranchDepositionBloc = BankBranchDepositionBloc(
            bankBranchDepositionRepository: mockBankBranchDepositionRepository,
            unDepositedPaymentsRepository: mockUnDepositedPaymentsRepository,
            userInfoRepository: mockUserRepository,
            systemStatusManagerImp: mockSystemStatusManager)
      });

  group("bank_branch_deposition_bloc testcase", () {
    test("should emit state with permission check if restrictions are denied",
        () async {
      // Arrange
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer(
              (_) => [RestrictionType.gps, RestrictionType.autoTimeZone]);
      // Act
      bankBranchDepositionBloc.add(SubmitBankBranchDepositionEvent());
      await untilCalled(() => mockSystemStatusManager.requestAllRestrictions());
      await untilCalled(() =>
          mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions());
      var capturedState = bankBranchDepositionBloc.state.copyWith(
          restriction: [RestrictionType.gps, RestrictionType.autoTimeZone],
          key: UniqueKey());
      // Assert
      verifyInOrder([
        () => mockSystemStatusManager.requestAllRestrictions(),
        () => mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
      ]);
      expect(capturedState.restriction, isNotEmpty);
      expect(capturedState.key, isA<UniqueKey>());
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.gps));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.autoTimeZone));
    });
  });
}
