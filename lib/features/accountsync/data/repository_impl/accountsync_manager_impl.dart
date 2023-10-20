import 'package:dio/dio.dart';
import 'package:fos_collection/features/accountsync/data/datasource/accountsync_api.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';
import "package:storage/storage_manager.dart";

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/account_offline_entity.dart';
import 'accountsync_repository_impl.dart';
import 'package:flutter/material.dart';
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
    accountSyncRepository = AccountSyncRepositoryImpl();
    _storage = Storage.localManager;
  }

  bool isStartAccountSync = false;
  int pageSize = 50;
  int? totalCount;

  int currentPageNumber = 0;

  @override
  Future<void> startAccountSync() async {
    // NOTE: Remove it
    await _storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate, value: null);
    await _storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await _storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
    // Synchronization is in progress
    if (isStartAccountSync) {
      return;
    }
    isStartAccountSync = true;
    await _startedAccountSync();
  }

  Future<void> _startedAccountSync() async {
    DateTime? lastSyncDate = await _storage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);
    DateTime? inProgressAllocAccSyncDate = await _storage.getItem(key: LocalStorageKey.inProgressAllocAccSyncDate);

    DateTime currentDate = DateTime.now();
    currentDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    if (lastSyncDate != null && _isSameDay(lastSyncDate, currentDate)) {
      isStartAccountSync = false;
      return;
    }

    if (inProgressAllocAccSyncDate != null && _isSameDay(inProgressAllocAccSyncDate, currentDate)) {
      final currentPageNumberLastTimeStopSaved = await _storage.getItem(key: LocalStorageKey.inProgressAllocAccSyncDate);
      if (currentPageNumberLastTimeStopSaved > currentPageNumber) {
        currentPageNumber = currentPageNumberLastTimeStopSaved;
      }
    }

    final Result<dynamic> result =
        await accountSyncRepository.fetchAllocatedAccountsForOffline(
            "12345", DateTime.now(), currentPageNumber, pageSize);
    if (result is Success<AccountOfflineDataEntity>) {
      var accounts = result.data.allocatedAccounts;
      if (accounts.isEmpty) {
        await _finishedAccountSync(currentDate);
        return;
      }

      // Server records got null
      totalCount ??= result.data.totalCount;

      if (totalCount != null) {
        currentPageNumber += pageSize;
        _updateInProgressCurrentSync(currentDate);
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
    await _storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: currentDate);
    await _storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: currentPageNumber);
  }

  Future<void> _stoppedAccountSync(DateTime currentDate) async {
    isStartAccountSync = false;
  }

  Future<void> _finishedAccountSync(DateTime currentDate) async {
    currentPageNumber = 0;
    // Save lastSyncDate to currentDate
    _clearOutDatedAccountsFromDB();
    await _storage.setItem(
        key: LocalStorageKey.lastAllocAccSyncDate, value: currentDate);
    await _storage.setItem(
        key: LocalStorageKey.inProgressAllocAccSyncDate, value: null);
    await _storage.setItem(
        key: LocalStorageKey.inProgressAllocAccCurrentPageNumber, value: null);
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
