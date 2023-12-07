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