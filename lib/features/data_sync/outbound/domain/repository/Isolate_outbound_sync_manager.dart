import "dart:async";

import "package:network/utils/connectivity_info.dart";

import "../../data/repository_impl/isolated_outbound_sync_manager_impl.dart";

mixin IsolateOutboundSyncManagerDelegate {
  void onSyncStarted();

  void onSyncInProgress();

  void onSyncCompleted();

  void onSyncFailed();
}

abstract class IsolateOutboundSyncManager {
  static IsolateOutboundSyncManager shared = IsolateOutboundSyncManagerImpl(
    networkConnectivityInfo:
        NetworkConnectivityInfo(streamController: StreamController()),
    isolatedOutboundSyncCall: InitiateOutboundSync.executeOutboundStart,
  );

  late bool isIsolateRunning;

  IsolateOutboundSyncManagerDelegate? delegate;

  Future<void> executeOutbound();

  void dispose();
}
