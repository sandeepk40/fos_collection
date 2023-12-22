import "../../data/respository_impl/isolated_outbound_sync_manager_impl.dart";

abstract class IsolateOutboundSyncManager {
  static IsolateOutboundSyncManager shared = IsolateOutboundSyncManagerImpl();

  late bool isStartSync;
  Future<void> executeOutbound();
}
