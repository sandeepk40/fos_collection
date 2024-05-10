import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../collection_dashboard/presentation/bloc/home_screen_bloc_test.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

class MockNotificationsDbDataSource extends Mock
    implements NotificationsDbDataSource {}

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

void main() {
  late NotificationBloc notificationBloc;
  late MockNotificationRepository mockNotificationRepository;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockNotificationsDbDataSource mockNotificationsDbDataSource;
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late AccountDetailsEntity accountDetailsEntity;

  AccountDetailsRequestModel accountDetailsRequestModel =
      AccountDetailsRequestModel(hpaNumber: "12345");

  setUp(
    () => {
      accountDetailsEntity = AccountDetailsEntity(),
      mockNotificationRepository = MockNotificationRepository(),
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
      mockNotificationsDbDataSource = MockNotificationsDbDataSource(),
      mockAccountDetailsRepository = MockAccountDetailsRepository(),
      notificationBloc = NotificationBloc(
        accountDetailsRepository: mockAccountDetailsRepository,
        notificationSource: mockNotificationsDbDataSource,
        notificationsRepository: mockNotificationRepository,
        networkConnectivityInfo: mockNetworkConnectivityInfo,
      )
    },
  );

  tearDown(() {
    notificationBloc.close();
  });

  test("Emit getAccountDetails when Linked Loan notification is clicked",
      () async {
    when(() => mockAccountDetailsRepository.fetchAccountDetails(
        accountDetailsRequestModel: accountDetailsRequestModel)).thenAnswer(
      (_) => Future.value(
        Success(
          accountDetailsEntity,
        ),
      ),
    );

    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    notificationBloc.add(GetAccountDetails(hpaNo: "12345"));

    final expectedState = notificationBloc.state.copyWith(
      notificationList: [],
      isOffline: true,
      key: ValueKey(0),
      networkStatus: await mockNetworkConnectivityInfo.isInternetAvailable(),
      accountDetailsEntity: accountDetailsEntity,
      redirectToLinkedLoan: true,
    );

    expect(
      notificationBloc.stream,
      emits(expectedState),
    );
  });
}
