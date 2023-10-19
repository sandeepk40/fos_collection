import 'package:dio/dio.dart';
import 'package:fos_collection/features/accountsync/data/datasource/accountsync_api.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import "package:storage/storage_manager.dart";

import '../../domain/entities/account_offline_entity.dart';
import 'accountsync_repository_impl.dart';

abstract class AccountSyncManager {
  static AccountSyncManager syncManager = AccountSyncManagerImpl();

  void initialize();

  Future<void> startAccountSync();
}

class AccountSyncManagerImpl implements AccountSyncManager {
  late AccountSyncRepository accountSyncRepository;
  late Storage _storage;

  @override
  void initialize() {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://localhost:3001/",
        responseType: ResponseType.json,
      ),
    );
    DioClient().dio;
    // dio.options.baseUrl = "http://localhost:3001/";
    accountSyncRepository = AccountSyncRepositoryImpl(AccountSyncApi(dio));
    _storage = Storage.localManager;
  }

  bool isStartAccountSync = false;
  int pageSize = 100;
  int? totalCount;

  int currentPageNumber = 0;
  String lastAccountSyncDateKey = "lastAccountSyncDate";

  @override
  Future<void> startAccountSync() async {
    await _storage.setItem(key: lastAccountSyncDateKey, value: null);
    // Synchronization is in progress
    if (isStartAccountSync) {
      return;
    }
    await _startedAccountSync();
  }

  Future<void> _startedAccountSync() async {
    DateTime? lastSyncDate = await _storage.getItem(key: "lastSyncDate");

    DateTime currentDate = DateTime.now();
    currentDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    if (lastSyncDate != null && _isSameDay(lastSyncDate, currentDate)) {
      isStartAccountSync = false;
      return;
    }
    isStartAccountSync = true;
    List<dynamic> result =
        await accountSyncRepository.fetchAllocatedAccountsForOffline(
            "12345", DateTime.now(), currentPageNumber, pageSize);
    List<AccountOfflineEntity> accounts = result[0];

    // Server records got null
    totalCount ??= result[1];

    if (totalCount != null) {
      // Terminal condition: end of synchronization
      currentPageNumber += pageSize;

      // Current Page Number to fetch from api got accessed from total record on server.
      if (currentPageNumber >= totalCount!) {
        await _stoppedAccountSync(currentDate);
        return;
      }
      // initiate next pagination api invoke
      await _startedAccountSync();
    } else {
      isStartAccountSync = false;
      //await _stoppedAccountSync(currentDate);
    }
  }

  Future<void> _stoppedAccountSync(DateTime currentDate) async {
    currentPageNumber = 0;
    // Save lastSyncDate to currentDate
    _clearOutDatedAccountsFromDB();
    await _storage.setItem(key: lastAccountSyncDateKey, value: currentDate);
    isStartAccountSync = false;
  }

  void _clearOutDatedAccountsFromDB() {
    // Clear the database
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
