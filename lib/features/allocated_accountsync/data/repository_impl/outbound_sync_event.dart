abstract class OutboundSyncEvent {
  Future<void> execute({required String id});
}
