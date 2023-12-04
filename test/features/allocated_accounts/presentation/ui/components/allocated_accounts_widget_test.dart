import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/features/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/allocated_accounts/domain/repositories/allocated_accounts_repository.dart";

import "../../../mock_data/mock_allocated_accounts_remote_data_source.dart";

void main() {
  late AllocatedAccountsRepository accountListingRepository;
  late AllocatedAccountsFiltersRepository filterRepository;
  late  AllocatedAccountApi allocatedAccountApi;
  late AllocatedAccountsFiltersRemoteDataSource filterApi;


  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();

    locator = GetIt.instance;
    locator.registerLazySingleton<PerformanceMonitorManager>(
          () => MockPerformanceMonitorManager(),
    );

    promoRemoteDataSource = MockPromoRemoteDataSource();
    promoRepository =
        PromoRepositoryImpl(promoRemoteDataSource: promoRemoteDataSource);
    suggestedPromosUseCase =
        SuggestedPromosUseCase(promoRepository: promoRepository);
    ImageWidget.enableNetworkImageForTesting = true;
  });

  testWidgets('Allocated Accounts - Listing Page', (WidgetTester tester) async {
    allocatedAccountApi= MockAllocatedAccountSuccessApi();

  });
}