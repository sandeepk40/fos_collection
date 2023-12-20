
import "dart:math";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";
import "package:meta/meta.dart";

import "../../../../core/constants/app_strings.dart";
import "../../data/model/helpdesk_issue_data_model.dart";
import "../../data/model/raise_a_ticket_data.dart";

part "helpdesc_event.dart";
part "helpdesc_state.dart";

class HelpDescBloc extends Bloc<HelpDescEvent, HelpDescState> {

  var data = RaiseATicketData();
  int count =-1;

  HelpDescBloc() : super(HelpDescInitialState())  {
    on<GetInitialValues>(_getInitialValues);
    on<SetSelectedIssue>(_setSelectedIssue);
    on<SetSelectedSubIssue>(_setSelectedSubIssue);
    on<UpdateComment>(_updateComments);
    on<SetMediaList>(_setMediaList);
    on<RemovedMediaItem>(_removeMediaItem);
    on<SubmitEvent>(_submitEvent);
  }

  Future<void> _getInitialValues(GetInitialValues event,
      Emitter<HelpDescState> emit) async {
    addDataForIssueList();
    checkSubmitValid();
    emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }

  Future<void> _setSelectedIssue(SetSelectedIssue event,
      Emitter<HelpDescState> emit) async {
    count = event.selectedIndex;
    data.selectedIssue = event.selectedIssue;
    data.selectedSubIssue = kEmptyString;
    data.selectedIssuePosition = event.selectedIndex;
    checkSubmitValid();
    emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }


  Future<void> _setSelectedSubIssue(SetSelectedSubIssue event,
      Emitter<HelpDescState> emit) async {
    count = Random().nextInt(90) + 10;
    data.selectedSubIssue = event.selectedSubIssue;
    checkSubmitValid();
    emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }
  Future<void> _setMediaList(SetMediaList event,
      Emitter<HelpDescState> emit) async {
    count = Random().nextInt(90) + 10;
    checkSubmitValid();
    data.files.addAll(event.fileList);
    emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }

  Future<void> _updateComments(UpdateComment event,
      Emitter<HelpDescState> emit) async {
    count = Random().nextInt(90) + 10;
    data.comments = event.comments;
    checkSubmitValid();
    emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }

  Future<void> _removeMediaItem(RemovedMediaItem event,
      Emitter<HelpDescState> emit) async {
    count = Random().nextInt(90) + 10;
    data.files.clear();
    data.files.addAll(event.fileList);
    data.files.removeAt(event.index);
    emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }

  Future<void> _submitEvent(SubmitEvent event,
      Emitter<HelpDescState> emit) async {
    count = Random().nextInt(90) + 10;
    // emit(HelpDescLoadedState(data:data,state_key: ValueKey(count)));
  }

  Future<void> addDataForIssueList() async{
    var value = Issue_SubIssue_Data(issueName: kIssueType1,subIssues: [kLoginIssue,kAppPerformanceIssue,kCrashIssue,kDeRegisterIssue,kOtherIssue]);
    data.issueList.add(value);
    value = Issue_SubIssue_Data(issueName: kIssueType2,subIssues:  [kReceiptIssue,kQRIssue,kSOAIssue,kOtherIssue]);
    data.issueList.add(value);
  }

  void checkSubmitValid(){
    bool isValid = true;
    if(data.selectedIssue.isEmpty || data.selectedSubIssue.isEmpty){
      isValid = false;
    }
    if(data.selectedSubIssue == kOtherIssue && data.comments.isEmpty){
      isValid = false;
    }
    data.isSubmitEnabled =  isValid;
  }

}
