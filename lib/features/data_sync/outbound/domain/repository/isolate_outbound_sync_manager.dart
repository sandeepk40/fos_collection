import "dart:async";

import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/utils/connectivity_info.dart";

import "../../data/repository_impl/isolated_outbound_sync_manager_impl.dart";
import "outbound_sync_manager.dart";

mixin IsolateOutboundSyncManagerDelegate {
  void onSyncStarted();

  void onSyncInProgress();

  void onSyncCompleted();

  void onSyncFailed();
}

abstract class IsolateOutboundSyncManager {
  static IsolateOutboundSyncManager shared = IsolateOutboundSyncManagerImpl(
    networkConnectivityInfo:
        ConnectivityHelperImpl(streamController: StreamController()),
    isolatedOutboundSyncCall: InitiateOutboundSync.executeOutboundStart,
  );

  late bool isIsolateRunning;

  IsolateOutboundSyncManagerDelegate? delegate;

  Future<void> executeOutbound();
  StreamSubscription? setObserver(Function(OutboundSyncStatus)? closure);

  void startOutboundSyncScheduler();

  void dispose();
}
