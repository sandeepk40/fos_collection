enum OutboundSyncStatus { started, inProgress, finished, failed, alreadySynced }

extension OutboundSyncStatusExtension on OutboundSyncStatus {
  bool get isOutBoundSyncCompleted {
    if (this == OutboundSyncStatus.finished ||
        this == OutboundSyncStatus.alreadySynced) {
      return true;
    }
    return false;
  }
}

abstract class OutboundSyncManager {
  Future<bool> execute({Function(OutboundSyncStatus status)? sendInfo});
}
