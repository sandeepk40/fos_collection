enum OutboundSyncStatus { started, finished, failed, alreadySynced }

abstract class OutboundSyncManager {
  Future<bool> execute({Function(OutboundSyncStatus status)? sendInfo});
}
