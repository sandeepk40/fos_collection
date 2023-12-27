import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_entity.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_request_entity.dart";
import "package:fos_collection/features/hpa_search/domain/repositories/hpa_search_repository.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../allocated_accounts/mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockHpaSearchRepository extends Mock implements HpaSearchRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late MockHpaSearchRepository mockHpaSearchRepository;
  late HpaSearchBloc hpaSearchBloc;
  late AllocatedAccountsRepositoryImpl accountsRepositoryImpl;
  late MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi;
  late MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource;
  setUp(() => {
        mockAllocatedAccountSuccessApi = MockAllocatedAccountSuccessApi(),
        mockAllocatedAccountsDbSource = MockAllocatedAccountsDbSource(),
        mockHpaSearchRepository = MockHpaSearchRepository(),
        accountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            accountListingDbDataSource: mockAllocatedAccountsDbSource),
        hpaSearchBloc =
            HpaSearchBloc(allocatedAccountsRepository: accountsRepositoryImpl)
      });

  List<HpaSearchAccountEntity> getSearchedAccount() {
    List<HpaSearchAccountEntity> listAllocatedAccounts = [];
    HpaSearchAccountEntity hpaSearchAccountEntity = HpaSearchAccountEntity(
      accountName: "Balram",
      accountType: "FINONE",
      loanAccountNumber: "LOREM123456354",
      amount: "10000",
      dDate: "23 Sep 2023",
      caseType: CaseType.PD,
      ccReferred: true,
      openingDPD: "10",
      currentDPD: "20",
      riskRatingColor:
          CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
              .riskTypeColor,
      riskRatingText:
          CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
              .riskTypeText,
    );
    listAllocatedAccounts.add(hpaSearchAccountEntity);
    return listAllocatedAccounts;
  }
  //TODO: We need to fix
/*
  group("HpaSearchBloc", () {
    test("emits HpaSearchDataState", () async {
      when(() => mockHpaSearchRepository.searchHpaNumberAccount(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(HpaSearchEntity(
            getSearchedAccount(),
            10,
          )),
        ),
      );
      // Act
      hpaSearchBloc.add(HpaNumberSearchEvent());
      await untilCalled(
          () => mockHpaSearchRepository.searchHpaNumberAccount(any()));
      // Assert
      verify(() => mockHpaSearchRepository.searchHpaNumberAccount(any()));
    });

    test("emits HpaSearchDataState", () async {
      when(() => mockHpaSearchRepository.searchHpaNumberAccount(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(HpaSearchEntity(
            [],
            10,
          )),
        ),
      );
      // Act
      hpaSearchBloc.add(HpaNumberSearchEvent());
      await untilCalled(
          () => mockHpaSearchRepository.searchHpaNumberAccount(any()));
      // Assert
      verify(() => mockHpaSearchRepository.searchHpaNumberAccount(any()));
    });

    test("Emit Error States Verify when _onApplyFilterDataUpdateEvent is added",
        () async {
      when(() => mockHpaSearchRepository.searchHpaNumberAccount(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      // Act
      hpaSearchBloc.add(HpaNumberSearchEvent());

      // Create an instance of Failure with the same message.
      final expectedStates = [
        HpaSearchDataState(hpaSearchStatus: HpaSearchStatus.loaded),
      ];
      expectLater(hpaSearchBloc.stream, emitsInOrder(expectedStates));
    });
  });*/
}
