abstract class OutboundSyncEvent {
  Future<void> execute({required String hpaNumber});
}
