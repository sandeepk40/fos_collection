part of "helpdesc_bloc.dart";

@immutable
abstract class HelpDescEvent extends Equatable {
  const HelpDescEvent();
}

class GetInitialValues extends HelpDescEvent {
  GetInitialValues();
  @override
  List<Object?> get props => [];
}
class SetSelectedIssue extends HelpDescEvent {
  int selectedIndex;
  String selectedIssue;
  SetSelectedIssue(this.selectedIssue,this.selectedIndex);
  @override
  List<Object?> get props => [selectedIssue,selectedIndex];
}
class UpdateComment extends HelpDescEvent {
  String comments;
  UpdateComment(this.comments);
  @override
  List<Object?> get props => [comments];
}
class SetSelectedSubIssue extends HelpDescEvent {
  String selectedSubIssue;
  SetSelectedSubIssue(this.selectedSubIssue);
  @override
  List<Object?> get props => [selectedSubIssue];
}
class SetMediaList extends HelpDescEvent {
  List<XFile> fileList;
  SetMediaList(this.fileList);
  @override
  List<Object?> get props => [fileList];
}
class RemovedMediaItem extends HelpDescEvent {
  int index;
  List<XFile> fileList;
  RemovedMediaItem(this.index,this.fileList);
  @override
  List<Object?> get props => [index,fileList];
}
class SubmitEvent extends HelpDescEvent {
  SubmitEvent();
  @override
  List<Object?> get props => [];
}