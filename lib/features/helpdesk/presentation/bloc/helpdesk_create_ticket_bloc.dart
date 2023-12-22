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


part "helpdesk_create_ticket_event.dart";

part "helpdesk_create_ticket_state.dart";

class HelpDeskBloc extends Bloc<HelpDeskEvent, HelpDeskLoadedState> {
  var data = RaiseATicketData();
  late HelpdeskRepository repository;
  int count = -1;

  HelpDeskBloc({HelpdeskRepository? helpdeskRepository})
      : super(HelpDeskLoadedState()) {
    repository = helpdeskRepository ??
        HelpdeskRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            helpdeskCreateTicketApi:
                HelpdeskCreateTicketApi(CollectionNetworkClient().dio));
    on<GetInitialValues>(_getInitialValues);
    on<OnSelectedIssue>(_setSelectedIssue);
    on<OnSelectedSubIssue>(_setSelectedSubIssue);
    on<OnCommentUpdated>(_updateComments);
    on<UpdateMediaList>(_setMediaList);
    on<OnMediaItemRemoved>(_removeMediaItem);
    on<OnSubmitEvent>(_submitEvent);
    on<OnSuccessPopDismiss>(_onSuccessPopDismiss);
  }

  Future<void> _getInitialValues(
      GetInitialValues event, Emitter<HelpDeskLoadedState> emit) async {
    await _addDataForIssueList();
    _checkSubmitValid();
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setSelectedIssue(
      OnSelectedIssue event, Emitter<HelpDeskLoadedState> emit) async {
    count = event.selectedIndex;
    data.selectedIssue = event.selectedIssue;
    data.selectedSubIssue = kEmptyString;
    data.selectedIssuePosition = event.selectedIndex;
    _checkSubmitValid();
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setSelectedSubIssue(
      OnSelectedSubIssue event, Emitter<HelpDeskLoadedState> emit) async {
    count = Random().nextInt(90) + 10;
    data.selectedSubIssue = event.selectedSubIssue;
    _checkSubmitValid();
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setMediaList(
      UpdateMediaList event, Emitter<HelpDeskLoadedState> emit) async {
    count = Random().nextInt(90) + 10;
    data.files.addAll(event.fileList);
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _updateComments(
      OnCommentUpdated event, Emitter<HelpDeskLoadedState> emit) async {
    count = Random().nextInt(90) + 10;
    data.comments = event.comments;
    _checkSubmitValid();
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _removeMediaItem(
      OnMediaItemRemoved event, Emitter<HelpDeskLoadedState> emit) async {
    count = Random().nextInt(90) + 10;
    data.files.removeAt(event.index);
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _onSuccessPopDismiss(
      OnSuccessPopDismiss event, Emitter<HelpDeskLoadedState> emit) async {
    count = kPopScreenFlag;
    data.ticketId ="";
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.popScreen));
  }

  Future<void> _submitEvent(
      OnSubmitEvent event, Emitter<HelpDeskLoadedState> emit) async {
    count = Random().nextInt(90) + 10;
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.loading));
    var attachment;
      if(data.files.isNotEmpty) {
        attachment = [];
        for (var file in data.files) {
          attachment.add(await imageToBase64(file));
        }
      }

      if(loggedInUserEmail?.isNotEmpty == true){
        var request = HelpdeskCreateTicketRequestModel(
            email: loggedInUserEmail ?? "",
            applicationName: "FOS APP",
            subCategory1: data.selectedIssue,
            subCategory2: data.selectedSubIssue,
            briefDescription: data.comments ?? "None",
            attachments: attachment );
        print(jsonEncode(request.toJson()));
        final Result<HelpdeskCreateTicketResponseModel> resultCreateTicket = await repository.createTicket(request);
        if (resultCreateTicket is Success<HelpdeskCreateTicketResponseModel>) {
          handleCreateTicketSuccess(
              emit, resultCreateTicket.data as HelpdeskCreateTicketResponseModel);
        } else if (resultCreateTicket is Fail) {
          handleCreateTicketFailure(emit, resultCreateTicket as Fail);
        }
      } else {
        handleCreateTicketFailure(emit, Fail(ErrorResponse("user_email_error",<String>['FOS APP lacks information- email'])));
      }
    }

  Future<void> _addDataForIssueList() async {
    var value = IssueSubIssueData(issueName: kIssueType1, subIssues: [
      kLoginIssue,
      kAppPerformanceIssue,
      kCrashIssue,
      kDeRegisterIssue,
      kOtherIssue
    ]);
    data.issueList.add(value);
    value = IssueSubIssueData(
        issueName: kIssueType2,
        subIssues: [kReceiptIssue, kQRIssue, kSOAIssue, kOtherIssue]);
    data.issueList.add(value);
  }

  void _checkSubmitValid() {
    bool isValid = true;
    if (data.selectedIssue.isEmpty || data.selectedSubIssue.isEmpty) {
      isValid = false;
    }
    if (data.selectedSubIssue == kOtherIssue && data.comments.isEmpty) {
      isValid = false;
    }
    data.isSubmitEnabled = isValid;
  }

  void handleCreateTicketFailure(Emitter<HelpDeskLoadedState> emit, Fail failure) {
    count = Random().nextInt(90) + 10;
    emit(state.copyWith(data: data, state_key: ValueKey(count),status: HelpDeskCreateTicketStatus.none));
  }

  void handleCreateTicketSuccess(Emitter<HelpDeskLoadedState> emit,
      HelpdeskCreateTicketResponseModel helpdeskCreateTicketResponseModel) {
    String ticketId =
        "SR-${helpdeskCreateTicketResponseModel.data?.serviceRequest?.id ?? ""}";
    data.ticketId = ticketId;
    emit(state.copyWith(data: data, state_key: ValueKey(100),status: HelpDeskCreateTicketStatus.success));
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
