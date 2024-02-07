import "../../data/repository_impl/isolated_outbound_sync_manager_impl.dart";

mixin IsolateOutboundSyncManagerDelegate {
  void onSyncStarted();

  void onSyncInProgress();

  void onSyncCompleted();

  void onSyncFailed();
}

abstract class IsolateOutboundSyncManager {
  static IsolateOutboundSyncManager shared = IsolateOutboundSyncManagerImpl();

  late bool isIsolateRunning;

  IsolateOutboundSyncManagerDelegate? delegate;

  Future<void> executeOutbound();
}
