enum OutboundSyncStatus { started, finished, failed }

abstract class OutboundSyncManager {
  Future<bool> execute({Function(OutboundSyncStatus status)? sendInfo});
}
