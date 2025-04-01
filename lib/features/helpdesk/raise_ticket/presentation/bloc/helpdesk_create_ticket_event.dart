part of "helpdesk_create_ticket_bloc.dart";

sealed class HelpDeskEvent extends Equatable {
  const HelpDeskEvent();
}

final class GetInitialValues extends HelpDeskEvent {
  final bool? isBusiness;
  GetInitialValues({this.isBusiness});

  @override
  List<Object?> get props => [isBusiness];
}

final class OnSelectedIssue extends HelpDeskEvent {
  final int selectedIndex;
  final String selectedIssue;

  const OnSelectedIssue(
      {required this.selectedIssue, required this.selectedIndex});

  @override
  List<Object?> get props => [selectedIssue, selectedIndex];
}

final class OnCommentUpdated extends HelpDeskEvent {
  final String comments;

  const OnCommentUpdated({required this.comments});

  @override
  List<Object?> get props => [comments];
}

final class OnSelectedSubIssue extends HelpDeskEvent {
  final String selectedSubIssue;

  const OnSelectedSubIssue({required this.selectedSubIssue});

  @override
  List<Object?> get props => [selectedSubIssue];
}

final class UpdateMediaList extends HelpDeskEvent {
  final List<XFile> fileList;

  const UpdateMediaList({required this.fileList});

  @override
  List<Object?> get props => [fileList];
}

final class OnMediaItemRemoved extends HelpDeskEvent {
  final int index;
  final List<XFile> fileList;

  const OnMediaItemRemoved({required this.index, required this.fileList});

  @override
  List<Object?> get props => [index, fileList];
}

final class OnSubmitEvent extends HelpDeskEvent {
  OnSubmitEvent();

  @override
  List<Object?> get props => [];
}

final class ResetDataEvent extends HelpDeskEvent {
  ResetDataEvent();

  @override
  List<Object?> get props => [];
}
