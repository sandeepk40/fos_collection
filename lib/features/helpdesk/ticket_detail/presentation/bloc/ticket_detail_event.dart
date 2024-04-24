part of "ticket_detail_bloc.dart";

@immutable
abstract class TicketDetailEvent extends Equatable {}

class GetUserTicketDetailEvent extends TicketDetailEvent {
  final String ticketId;
  GetUserTicketDetailEvent({required this.ticketId});

  @override
  List<Object?> get props => [ticketId];
}

class UpdateTicketEvent extends TicketDetailEvent {
  UpdateTicketEvent();
  @override
  List<Object?> get props => [];
}

class ViewCommetDocumentUploadEvent extends TicketDetailEvent {
  final bool? isExpanded;

  ViewCommetDocumentUploadEvent({this.isExpanded});
  @override
  List<Object?> get props => [isExpanded];
}

class OnCommentUpdated extends TicketDetailEvent {
  final String comments;

  OnCommentUpdated({required this.comments});

  @override
  List<Object?> get props => [comments];
}

class UpdateMediaList extends TicketDetailEvent {
  final List<XFile> fileList;

  UpdateMediaList({required this.fileList});

  @override
  List<Object?> get props => [fileList];
}

class OnMediaItemRemoved extends TicketDetailEvent {
  final int index;
  final List<XFile> fileList;

  OnMediaItemRemoved({required this.index, required this.fileList});

  @override
  List<Object?> get props => [index, fileList];
}
