part of "helpdesk_bloc.dart";

@immutable
abstract class HelpDeskEvent extends Equatable {
  const HelpDeskEvent();
}

class GetInitialValues extends HelpDeskEvent {
  GetInitialValues();
  @override
  List<Object?> get props => [];
}
class SetSelectedIssue extends HelpDeskEvent {
  int selectedIndex;
  String selectedIssue;
  SetSelectedIssue(this.selectedIssue,this.selectedIndex);
  @override
  List<Object?> get props => [selectedIssue,selectedIndex];
}
class UpdateComment extends HelpDeskEvent {
  String comments;
  UpdateComment(this.comments);
  @override
  List<Object?> get props => [comments];
}
class SetSelectedSubIssue extends HelpDeskEvent {
  String selectedSubIssue;
  SetSelectedSubIssue(this.selectedSubIssue);
  @override
  List<Object?> get props => [selectedSubIssue];
}
class SetMediaList extends HelpDeskEvent {
  List<XFile> fileList;
  SetMediaList(this.fileList);
  @override
  List<Object?> get props => [fileList];
}
class RemovedMediaItem extends HelpDeskEvent {
  int index;
  List<XFile> fileList;
  RemovedMediaItem(this.index,this.fileList);
  @override
  List<Object?> get props => [index,fileList];
}
class SubmitEvent extends HelpDeskEvent {
  SubmitEvent();
  @override
  List<Object?> get props => [];
}