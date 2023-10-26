import 'package:network/repository/models/result.dart';
import "package:storage/storage_manager.dart";

import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/entities/allocated_account_offline_entity.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/repository/allocated_accountsync_manager.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/repository/allocated_accountsync_repository.dart';

class AllocatedAccountSyncManagerImpl implements AllocatedAccountSyncManager {
  late AllocatedAccountSyncRepository accountSyncRepository;
  late Storage storage;

  AllocatedAccountSyncManagerImpl({required this.accountSyncRepository, required this.storage});

  bool isStartAccountSync = false;
  int pageSize = 50;
  int? totalCount;

  int currentPageNumber = 0;

  @override
  Future<void> startAccountSync() async {
    // NOTE: Remove it
    /*
    await storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
    */
    // Synchronization is in progress
    if (isStartAccountSync) {
      return;
    }
    isStartAccountSync = true;
    await _startedAccountSync();
    isStartAccountSync = false;
  }

  Future<void> _startedAccountSync() async {
    DateTime? lastSyncDate = await storage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);
    DateTime? inProgressAllocAccSyncDate = await storage.getItem(key: LocalStorageKey.inProgressAllocAccSyncDate);

    DateTime currentDate = dayOfToday();
    if (lastSyncDate != null && _isSameDay(lastSyncDate, currentDate)) {
      isStartAccountSync = false;
      return;
    }

    if (inProgressAllocAccSyncDate != null && _isSameDay(inProgressAllocAccSyncDate, currentDate)) {
      int? currentPageNumberLastTimeStopSaved = await storage.getItem(key: LocalStorageKey.inProgressAllocAccCurrentPageNumber);
      if (currentPageNumberLastTimeStopSaved != null && currentPageNumberLastTimeStopSaved > currentPageNumber) {
        currentPageNumber = currentPageNumberLastTimeStopSaved;
      }
    }

    final Result<dynamic> result =
        await accountSyncRepository.fetchAllocatedAccountsForOffline(
            "12345", DateTime.now(), currentPageNumber, pageSize);
    if (result is Success<AllocatedAccountOfflineDataEntity>) {
      var accounts = result.data.allocatedAccounts;
      if (accounts.isEmpty) {
        await _finishedAccountSync(currentDate);
        return;
      }

      // Server records got null
      totalCount ??= result.data.totalCount;

      if (totalCount != null) {
        currentPageNumber += pageSize;
        await _updateInProgressCurrentSync(currentDate);
        // Current Page Number to fetch from api got accessed from total record on server.
        // Terminal condition: end of synchronization
        if (currentPageNumber >= totalCount!) {
          await _finishedAccountSync(currentDate);
          return;
        }
        // initiate next pagination api invoke
        await _startedAccountSync();
      } else {
        await _stoppedAccountSync(currentDate);
      }
    } else if (result is Fail) {
      // if (result.errorMessage == "Storage Failure") {}
      await _stoppedAccountSync(currentDate);
    }
  }

  Future<void> _updateInProgressCurrentSync(DateTime currentDate) async {
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: currentDate);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: currentPageNumber);
  }

  Future<void> _stoppedAccountSync(DateTime currentDate) async {
    isStartAccountSync = false;
  }

  Future<void> _finishedAccountSync(DateTime currentDate) async {
    currentPageNumber = 0;
    // Save lastSyncDate to currentDate
    _clearOutDatedAccountsFromDB(currentDate);
    await storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate, value: currentDate);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
    isStartAccountSync = false;
  }

  void _clearOutDatedAccountsFromDB(DateTime currentDate) {
    // Clear the database
    accountSyncRepository.clearOutDatedAccountsFromDB(currentDate);
  }

  DateTime dayOfToday() {
    DateTime currentDate = DateTime.now();
    return DateTime(currentDate.year, currentDate.month, currentDate.day);
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
