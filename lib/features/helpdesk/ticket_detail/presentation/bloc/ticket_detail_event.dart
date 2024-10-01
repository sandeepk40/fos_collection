part of "ticket_detail_bloc.dart";

sealed class TicketDetailEvent extends Equatable {}

final class GetUserTicketDetailEvent extends TicketDetailEvent {
  final String ticketId;
  GetUserTicketDetailEvent({required this.ticketId});

  @override
  List<Object?> get props => [ticketId];
}

final class UpdateTicketEvent extends TicketDetailEvent {
  UpdateTicketEvent();
  @override
  List<Object?> get props => [];
}

final class ViewCommetDocumentUploadEvent extends TicketDetailEvent {
  final bool? isExpanded;

  ViewCommetDocumentUploadEvent({this.isExpanded});
  @override
  List<Object?> get props => [isExpanded];
}

final class OnCommentUpdated extends TicketDetailEvent {
  final String comments;

  OnCommentUpdated({required this.comments});

  @override
  List<Object?> get props => [comments];
}

final class UpdateMediaList extends TicketDetailEvent {
  final List<XFile> fileList;

  UpdateMediaList({required this.fileList});

  @override
  List<Object?> get props => [fileList];
}

final class OnMediaItemRemoved extends TicketDetailEvent {
  final int index;
  final List<XFile> fileList;

  OnMediaItemRemoved({required this.index, required this.fileList});

  @override
  List<Object?> get props => [index, fileList];
}
