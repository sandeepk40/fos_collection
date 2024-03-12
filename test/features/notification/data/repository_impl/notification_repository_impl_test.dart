
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/notifications/data/datasource/remote/notifications_api.dart";
import "package:fos_collection/features/notifications/data/repository_impl/notifications_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";


class MockNotificationsDbDataSource extends Mock
    implements NotificationsDbDataSourceImpl {
}

class MockNotificationApi extends Mock
    implements NotificationsApi {
  MockNotificationApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
 late MockNotificationsDbDataSource notificationsDbDataSource;
  late MockNetworkConnectivityInfo networkConnectivityInfo;
  late NotificationsRepositoryImpl repositoryImpl;
  late MockNotificationApi _notificationsApi;
  late MockDio mockDio;

  setUp(() => {
    mockDio = MockDio(),
    networkConnectivityInfo = MockNetworkConnectivityInfo(),
    _notificationsApi = MockNotificationApi(mockDio),
    notificationsDbDataSource = MockNotificationsDbDataSource(),
    repositoryImpl = NotificationsRepositoryImpl(notificationsDbDataSource,_notificationsApi,networkConnectivityInfo);

  });

  group("allocated Accounts", () {

    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //assert
      expect(result, equals(true));
    });
  });
}
