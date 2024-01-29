import "dart:io";
import "dart:convert";
import "dart:typed_data";
import "package:bloc/bloc.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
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
  int count = 0;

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
    on<ResetDataEvent>(_resetData);
  }

  Future<void> _getInitialValues(
      GetInitialValues event, Emitter<HelpDeskLoadedState> emit) async {
    await _addDataForIssueList();
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setSelectedIssue(
      OnSelectedIssue event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.selectedIssue = event.selectedIssue;
    data.selectedSubIssue = kEmptyString;
    data.selectedIssuePosition = event.selectedIndex;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setSelectedSubIssue(
      OnSelectedSubIssue event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.selectedSubIssue = event.selectedSubIssue;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setMediaList(
      UpdateMediaList event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.files.addAll(event.fileList);
    emit(state.copyWith(
        data: data,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _updateComments(
      OnCommentUpdated event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.comments = event.comments;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _resetData(
      ResetDataEvent event, Emitter<HelpDeskLoadedState> emit) async {
    state.data?.selectedIssue = "";
    state.data?.selectedSubIssue = "";
    state.data?.comments = "";
    state.data?.files = [];
    state.data?.isSubmitEnabled = false;
    emit(state.copyWith(
        data: data,
        isReset: true,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _removeMediaItem(
      OnMediaItemRemoved event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.files.removeAt(event.index);
    emit(state.copyWith(
        data: data,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _submitEvent(
      OnSubmitEvent event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    emit(state.copyWith(
        isShowLoader: true,
        data: data,
        isReset: false,
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.loading));
    var attachment;
    if (data.files.isNotEmpty) {
      attachment = [];
      for (var file in data.files) {
        attachment.add(await imageToBase64(file));
      }
    }

    if (loggedInUserEmail?.isNotEmpty == true) {
      var request = HelpdeskCreateTicketRequestModel(
          email: loggedInUserEmail ?? "",
          applicationName: "FOS APP",
          subCategory1: data.selectedIssue,
          subCategory2: data.selectedSubIssue,
          briefDescription: data.comments.isEmpty ? "None" : data.comments,
          attachments: attachment);

      final Result<HelpdeskCreateTicketResponseModel> resultCreateTicket =
          await repository.createTicket(request);
      if (resultCreateTicket is Success<HelpdeskCreateTicketResponseModel>) {
        handleCreateTicketSuccess(
            emit, resultCreateTicket.data as HelpdeskCreateTicketResponseModel);
      } else if (resultCreateTicket is Fail) {
        handleCreateTicketFailure(emit, resultCreateTicket as Fail);
      }
    } else {
      handleCreateTicketFailure(
          emit,
          Fail(ErrorResponse("user_email_error",
              <String>["FOS APP lacks information- email"])));
    }
  }

  Future<void> _addDataForIssueList() async {
    var value = IssueSubIssueData(issueName: kIssueType1, subIssues: [
      kLoginIssue,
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

  void handleCreateTicketFailure(
      Emitter<HelpDeskLoadedState> emit, Fail failure) {
    count++;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        isShowLoader: false,
        alert: RecordPtpAlert(
            image: AppAsset.document_failed,
            title: kRaiseTicketSubmitFailureMessage,
            description: ""),
        state_key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.failure));
  }

  void handleCreateTicketSuccess(Emitter<HelpDeskLoadedState> emit,
      HelpdeskCreateTicketResponseModel helpdeskCreateTicketResponseModel) {
    String ticketId =
        "SR-${helpdeskCreateTicketResponseModel.data?.serviceRequest?.id ?? ""}";
    data.ticketId = ticketId;
    _checkSubmitValid();
    state.data?.selectedIssue = "";
    state.data?.selectedSubIssue = "";
    emit(state.copyWith(
        data: data,
        isShowLoader: false,
        alert: RecordPtpAlert(
            image: AppAsset.application_success,
            title: kRaiseTicketSubmitSuccessMessage,
            description: kTicketId + ticketId),
        state_key: ValueKey(100),
        status: HelpDeskCreateTicketStatus.success));
  }

  Future<String> imageToBase64(XFile file) async {
    File imageFile = File(file.path);
    // Read bytes from the file object
    Uint8List bytes = await imageFile.readAsBytes();
    // base64 encode the bytes
    String base64String = base64.encode(bytes);
    return base64String;
  }
}
