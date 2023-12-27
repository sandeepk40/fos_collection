abstract class OutboundSyncEvent {
  Future<void> execute({required String id});
}

abstract class PtpOutboundSyncEvent implements OutboundSyncEvent {}

abstract class PaymentOutboundSyncEvent implements OutboundSyncEvent {}
