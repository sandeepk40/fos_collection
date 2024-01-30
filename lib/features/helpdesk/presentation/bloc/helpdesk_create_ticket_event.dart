part of "helpdesk_create_ticket_bloc.dart";

@immutable
abstract class HelpDeskEvent extends Equatable {
  const HelpDeskEvent();
}

class GetInitialValues extends HelpDeskEvent {
  GetInitialValues();

  @override
  List<Object?> get props => [];
}

class OnSelectedIssue extends HelpDeskEvent {
  int selectedIndex;
  String selectedIssue;

  OnSelectedIssue(this.selectedIssue, this.selectedIndex);

  @override
  List<Object?> get props => [selectedIssue, selectedIndex];
}

class OnCommentUpdated extends HelpDeskEvent {
  String comments;

  OnCommentUpdated(this.comments);

  @override
  List<Object?> get props => [comments];
}

class OnSelectedSubIssue extends HelpDeskEvent {
  String selectedSubIssue;

  OnSelectedSubIssue(this.selectedSubIssue);

  @override
  List<Object?> get props => [selectedSubIssue];
}

class UpdateMediaList extends HelpDeskEvent {
  List<XFile> fileList;

  UpdateMediaList(this.fileList);

  @override
  List<Object?> get props => [fileList];
}

class OnMediaItemRemoved extends HelpDeskEvent {
  int index;
  List<XFile> fileList;

  OnMediaItemRemoved(this.index, this.fileList);

  @override
  List<Object?> get props => [index, fileList];
}

class OnSubmitEvent extends HelpDeskEvent {
  OnSubmitEvent();

  @override
  List<Object?> get props => [];
}

class ResetDataEvent extends HelpDeskEvent {
  ResetDataEvent();

  @override
  List<Object?> get props => [];
}
