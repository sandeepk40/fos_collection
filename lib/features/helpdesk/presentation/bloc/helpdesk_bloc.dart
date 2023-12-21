import "dart:math";
import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "../../../../core/constants/app_strings.dart";
import "../../data/model/helpdesk_issue_data_model.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";
import "../../data/model/raise_a_ticket_data.dart";
import "../../domain/repositories/helpdesk_repository.dart";
import "../../data/repository_impl/helpdesk_repository_impl.dart";
import "../../data/datasource/helpdesk_create_ticket_api.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../network/network_service.dart";
import "../../../../../core/constants/app_constants.dart";
import "package:network/endpoints/common/error_response.dart";

part "helpdesk_event.dart";

part "helpdesk_state.dart";

class HelpDeskBloc extends Bloc<HelpDeskEvent, HelpDeskState> {
  var data = RaiseATicketData();
  late HelpdeskRepository repository;
  int count = -1;

  HelpDeskBloc({HelpdeskRepository? helpdeskRepository})
      : super(HelpDeskInitialState()) {
    repository = helpdeskRepository ??
        HelpdeskRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            helpdeskCreateTicketApi:
                HelpdeskCreateTicketApi(CollectionNetworkClient().dio));
    on<GetInitialValues>(_getInitialValues);
    on<SetSelectedIssue>(_setSelectedIssue);
    on<SetSelectedSubIssue>(_setSelectedSubIssue);
    on<UpdateComment>(_updateComments);
    on<SetMediaList>(_setMediaList);
    on<RemovedMediaItem>(_removeMediaItem);
    on<SubmitEvent>(_submitEvent);
  }

  Future<void> _getInitialValues(
      GetInitialValues event, Emitter<HelpDeskState> emit) async {
    addDataForIssueList();
    checkSubmitValid();
    emit(HelpDeskLoadedState(data: data, state_key: ValueKey(count)));
  }

  Future<void> _setSelectedIssue(
      SetSelectedIssue event, Emitter<HelpDeskState> emit) async {
    count = event.selectedIndex;
    data.selectedIssue = event.selectedIssue;
    data.selectedSubIssue = kEmptyString;
    data.selectedIssuePosition = event.selectedIndex;
    checkSubmitValid();
    emit(HelpDeskLoadedState(data: data, state_key: ValueKey(count)));
  }

  Future<void> _setSelectedSubIssue(
      SetSelectedSubIssue event, Emitter<HelpDeskState> emit) async {
    count = Random().nextInt(90) + 10;
    data.selectedSubIssue = event.selectedSubIssue;
    checkSubmitValid();
    emit(HelpDeskLoadedState(data: data, state_key: ValueKey(count)));
  }

  Future<void> _setMediaList(
      SetMediaList event, Emitter<HelpDeskState> emit) async {
    count = Random().nextInt(90) + 10;
    checkSubmitValid();
    data.files.addAll(event.fileList);
    emit(HelpDeskLoadedState(data: data, state_key: ValueKey(count)));
  }

  Future<void> _updateComments(
      UpdateComment event, Emitter<HelpDeskState> emit) async {
    count = Random().nextInt(90) + 10;
    data.comments = event.comments;
    checkSubmitValid();
    emit(HelpDeskLoadedState(data: data, state_key: ValueKey(count)));
  }

  Future<void> _removeMediaItem(
      RemovedMediaItem event, Emitter<HelpDeskState> emit) async {
    count = Random().nextInt(90) + 10;
    data.files.clear();
    data.files.addAll(event.fileList);
    data.files.removeAt(event.index);
    emit(HelpDeskLoadedState(data: data, state_key: ValueKey(count)));
  }

  Future<void> _submitEvent(
      SubmitEvent event, Emitter<HelpDeskState> emit) async {
    var attachment = [];
    for (var file in data.files) {
      attachment.add(await imageToBase64(file));
    }
    if(loggedInUserEmail?.isNotEmpty == true){
      var request = HelpdeskCreateTicketRequestModel(
          email: loggedInUserEmail ?? "",
          applicationName: "FOS_APP",
          subCategory1: data.selectedIssue,
          subCategory2: data.selectedSubIssue,
          briefDescription: data.comments,
          attachments: attachment);
      final Result<HelpdeskCreateTicketResponseModel> resultCreateTicket =
      await repository.createTicket(request);
      if (resultCreateTicket is Success<HelpdeskCreateTicketResponseModel>) {
        handleCreateTicketSuccess(
            emit, resultCreateTicket as HelpdeskCreateTicketResponseModel);
      } else if (resultCreateTicket is Fail) {
        handleCreateTicketFailure(emit, resultCreateTicket as Fail);
      }
    } else {
      handleCreateTicketFailure(emit, Fail(ErrorResponse("user_email_error",<String>['FOS APP lacks information- email'])));
    }

  }

  Future<void> addDataForIssueList() async {
    var value = Issue_SubIssue_Data(issueName: kIssueType1, subIssues: [
      kLoginIssue,
      kAppPerformanceIssue,
      kCrashIssue,
      kDeRegisterIssue,
      kOtherIssue
    ]);
    data.issueList.add(value);
    value = Issue_SubIssue_Data(
        issueName: kIssueType2,
        subIssues: [kReceiptIssue, kQRIssue, kSOAIssue, kOtherIssue]);
    data.issueList.add(value);
  }

  void checkSubmitValid() {
    bool isValid = true;
    if (data.selectedIssue.isEmpty || data.selectedSubIssue.isEmpty) {
      isValid = false;
    }
    if (data.selectedSubIssue == kOtherIssue && data.comments.isEmpty) {
      isValid = false;
    }
    data.isSubmitEnabled = isValid;
  }

  void handleCreateTicketFailure(Emitter<HelpDeskState> emit, Fail failure) {
    /* emit(state.copyWith(
        showLoader: false,
        showMessage: failure.errorMessage,
        succesAlert: false));*/
  }

  void handleCreateTicketSuccess(Emitter<HelpDeskState> emit, HelpdeskCreateTicketResponseModel helpdeskCreateTicketResponseModel) {
    String ticketId = "SR-${helpdeskCreateTicketResponseModel.data?.serviceRequest?.id ?? ""}";
   // emit(state.copyWith(showLoader: false, succesAlert: true, showMessage: "SR-${helpdeskCreateTicketResponseModel.data.ticketId}"));
  }

  Future<String> imageToBase64(XFile file) async {
    File _imageFile = File(file.path);
    // Read bytes from the file object
    Uint8List _bytes = await _imageFile.readAsBytes();
    // base64 encode the bytes
    String _base64String = base64.encode(_bytes);
    return _base64String;
  }
}
