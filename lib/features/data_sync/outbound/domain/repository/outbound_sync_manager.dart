enum OutboundSyncStatus { started, finished }

abstract class OutboundSyncManager {
  Future<bool> execute({Function(OutboundSyncStatus status)? sendInfo});
}
