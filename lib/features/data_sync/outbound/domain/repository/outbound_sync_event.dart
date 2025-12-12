abstract class OutboundSyncEvent {
  Future<bool> execute({required String id});
}

abstract class MediaUploadOutboundSyncEvent {
  Future<bool> execute({required String id, required String recordType});
}

abstract class PtpOutboundSyncEvent implements OutboundSyncEvent {}

abstract class PaymentOutboundSyncEvent implements OutboundSyncEvent {}

abstract class PostEventOutboundSyncEvent implements OutboundSyncEvent {}

abstract class NonCustomerVisitOutboundSyncEvent implements OutboundSyncEvent {}
