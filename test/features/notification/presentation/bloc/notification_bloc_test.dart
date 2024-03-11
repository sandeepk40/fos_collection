import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:database/collection/notifications/tables/collections_notifications_db.dart";
import "package:database/collection/user_location/tables/user_location_data.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/extensions/number_extensions.dart";
import "package:fos_collection/core/utils/date_time_helper.dart"
as date_time_helper;
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/customer_traceable_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/supervisor_visit_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/record_ptp_repository_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/undeposited_payments_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/notifications/data/repository_impl/notifications_repository_impl.dart";
import "package:fos_collection/features/notifications/domain/entities/notification_entity.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "package:network/assets/constants.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}
class MockNotificationsRepositoryImpl extends Mock
    implements NotificationsRepositoryImpl {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockNotificationsDbDataSource extends Mock
    implements NotificationsDbDataSource {}

class MockCollectionsNotificationsDB extends Mock
    implements CollectionsNotificationsDB {}

class MockStorage extends Mock implements Storage {}

class MockNotificationsDbDataSourceImpl extends Mock
    implements NotificationsDbDataSourceImpl {
  @override
  bool saveGroupNotifications(List<CollectionsNotificationsDB> notifications) {
      return false;
  }

  @override
  Future<bool> markNotificationsAsRead(String notificationId) async {
    return true;
  }

  @override
  bool deleteOldNotifications(DateTime lastNDays) {
    return true;
  }

  @override
  int? getUnReadNotificationCount(DateTime lastNDays) {
    return 1;
  }
}

void main() {
  late MockNotificationsRepository mockRepository;
  late MockNotificationsRepositoryImpl mockRepositoryImpl;
  late NotificationBloc notificationBloc;
  late MockNotificationsDbDataSource mockNotificationsDbDataSource;
  late MockStorage mockStorage;


  setUp(() {
    mockRepository = MockNotificationsRepository();
    mockRepositoryImpl = MockNotificationsRepositoryImpl();
    mockNotificationsDbDataSource = MockNotificationsDbDataSource();
    mockStorage = MockStorage();
    notificationBloc = NotificationBloc(
      notificationSource: mockNotificationsDbDataSource,
      notificationsRepository: mockRepositoryImpl);
  });

  tearDown(() {
    notificationBloc.close();
  });

  group("Notification Bloc", () {
    test("emit when page is launched", () async {

      notificationBloc.add(GetInitialValues());
      await untilCalled(
              () => mockRepository.fetchStoredUserNotification());
      var expectedState1 = notificationBloc.state.copyWith(
          notificationList: [],
        networkStatus: true,
        state_key: ValueKey(notificationBloc.count),
        errorMessage: "",
        isNotificationItemClicked: false,
        selectedNotification: NotificationEntity(),
      );

      final expectedStates = [expectedState1];

      expectLater(notificationBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
