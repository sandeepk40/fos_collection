import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../../../accounts/account_details/data/datasource/remote/account_details_api.dart";
import "../../../accounts/account_details/data/model/account_details_request_model.dart";
import "../../../accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../accounts/account_details/domain/repositories/account_details_repository.dart";
import "../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../data/datasource/remote/notifications_api.dart";
import "../../data/repository_impl/notifications_repository_impl.dart";
import "../../domain/entities/notification_entity.dart";
import "../../domain/repositories/notifications_repository.dart";
part "notification_event.dart";
part "notification_state.dart";

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  late NotificationsRepository repository;
  late NetworkConnectivityInfo networkConnectivityInfo;
  late NotificationsDbDataSource notificationSource;
  late AccountDetailsRepository accountDetailsRepository;

  List<NotificationEntity> notificationList = [];
  AccountDetailsEntity accountDetailsEntity = AccountDetailsEntity();
  int count = 0;

  NotificationBloc({
    NotificationsRepository? notificationsRepository,
    NotificationsDbDataSource? notificationSource,
    AccountDetailsRepository? accountDetailsRepository,
    NetworkConnectivityInfo? networkConnectivityInfo,
  }) : super(NotificationState(notificationList: [])) {
    repository = notificationsRepository ??
        NotificationsRepositoryImpl(
            notificationsApi: NotificationsApi(CollectionNetworkClient().dio),
            notificationsDbDataSource: NotificationsDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.networkConnectivityInfo =
        networkConnectivityInfo ?? NetworkConnectivityInfo();
    this.notificationSource = notificationSource ??
        NotificationsDbDataSourceImpl(buildNumber: databaseSchemaVersion);
    this.accountDetailsRepository = accountDetailsRepository ??
        AccountDetailsRepositoryImpl(
          accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
          networkInfo: NetworkConnectivityInfo(),
          accountDetailsApi: AccountDetailsApi(
            // DioHelper.getDioClientMockoon(),
            CollectionNetworkClient().dio,
          ),
        );
    on<GetInitialValues>(_getInitialValues);
    on<UpdateReadStatus>(_updateReadStatus);
    on<GetAccountDetails>(_handleLinkedLoansNotification);
  }

  Future<void> _getInitialValues(
      GetInitialValues event, Emitter<NotificationState> emit) async {
    await _fetchUserNotification(event, emit);
    count++;
    emit(state.copyWith(
        notificationList: notificationList,
        isNotificationItemClicked: false,
        isOffline: await getNetworkStatus(),
        key: ValueKey(count),
        showLoader: false,
        networkStatus: await networkConnectivityInfo.isInternetAvailable()));
  }

  Future<bool> getNetworkStatus() async {
    return networkConnectivityInfo.isInternetAvailable();
  }

  Future<void> _updateReadStatus(
      UpdateReadStatus event, Emitter<NotificationState> emit) async {
    await _updateStatusOfNotification(event.notificationId);
    notificationList
        .firstWhere((element) => element.notificationId == event.notificationId)
        .isNotificationReadByUser = true;
    count++;
    emit(state.copyWith(
        notificationList: notificationList,
        isNotificationItemClicked: true,
        showLoader: false,
        selectedNotification: notificationList.firstWhere(
            (element) => element.notificationId == event.notificationId),
        key: ValueKey(count),
        networkStatus: await networkConnectivityInfo.isInternetAvailable()));
  }

  Future<void> _fetchUserNotification(
      GetInitialValues event, Emitter<NotificationState> emit) async {
    emit(state.copyWith(showLoader: true, notificationList: []));
    final Result result = await repository.fetchStoredUserNotification();
    if (result is Success<List<NotificationEntity>>) {
      notificationList = result.data;
    } else {
      notificationList = [];
    }
  }

  Future<void> _updateStatusOfNotification(String notificationId) async {
    notificationSource.markNotificationsAsRead(notificationId);
  }

  Future<void> _getAccountDetails(
      AccountDetailsRequestModel accountDetailsRequestModel) async {
    final Result result = await accountDetailsRepository.fetchAccountDetails(
        accountDetailsRequestModel: accountDetailsRequestModel);
    if (result is Success<AccountDetailsEntity>) {
      accountDetailsEntity = result.data;
    } else {
      accountDetailsEntity = AccountDetailsEntity();
    }
  }

  Future<void> _handleLinkedLoansNotification(
      GetAccountDetails event, Emitter<NotificationState> emit) async {
    final accountDetailsRequestModel =
        AccountDetailsRequestModel(hpaNumber: event.hpaNo);
    await _getAccountDetails(accountDetailsRequestModel);
    emit(state.copyWith(
      notificationList: notificationList,
      isOffline: await getNetworkStatus(),
      key: ValueKey(count),
      networkStatus: await networkConnectivityInfo.isInternetAvailable(),
      accountDetailsEntity: accountDetailsEntity,
      redirectToLinkedLoan: true,
      showLoader: false,
    ));
  }
}
