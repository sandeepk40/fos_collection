abstract class OutboundSyncEvent {
  Future<bool> execute({required String id});
}

abstract class PtpOutboundSyncEvent implements OutboundSyncEvent {}

abstract class PaymentOutboundSyncEvent implements OutboundSyncEvent {}
