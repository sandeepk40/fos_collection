
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/utils/connectivity_info.dart";

import "../../data/model/issue_data.dart";
import "../../data/model/raise_a_ticket_data.dart";

part "helpdesc_event.dart";
part "helpdesc_state.dart";

class HelpDescBloc extends Bloc<HelpDescEvent, HelpDescState> {

  var data = RaiseATicketData();

  HelpDescBloc() : super(HelpDescInitialState())  {
    on<GetInitialValues>(_getInitialValues);
    on<SetSelectedIssue>(_setSelectedIssue);
  }

  Future<void> _getInitialValues(GetInitialValues event,
      Emitter<HelpDescState> emit) async {
    addDataForIssueList();
    emit(HelpDescLoadedState(data:data));
  }

  Future<void> _setSelectedIssue(SetSelectedIssue event,
      Emitter<HelpDescState> emit) async {
    await addDataForIssueList();
    data.selectedIssue = event.selectedIssue;
    data.selectedIssuePosition = event.selectedIndex;
    emit(HelpDescLoadedState(data:data));
  }


  Future<void> addDataForIssueList() async{
    var value = IssueData("Technical", ["Login and authentication issue","Application performance issue","Application crashes and freezes","De-register device","Other issue, specify below"]);
    data.issueList.add(value);
    value = IssueData("Functional", ["Login and authentication issue","Application performance issue","Application crashes and freezes","De-register device","Other issue, specify below"]);
    data.issueList.add(value);
    value = IssueData("Other Issues", ["Login and authentication issue","Application performance issue","Application crashes and freezes","De-register device","Other issue, specify below"]);
    data.issueList.add(value);
  }

}
