import "dart:io";
import "dart:convert";
import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:dls/assets/app_asset.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:image_picker/image_picker.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/master_config.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../data/datasource/raise_helpdesk_ticket_api.dart";
import "../../data/model/helpdesk_issue_data_model.dart";
import "../../data/model/helpdesk_create_ticket_response_model.dart";
import "../../data/model/helpdesk_create_ticket_request_model.dart";
import "../../data/model/raise_a_ticket_data.dart";
import "../../domain/repositories/raise_ticket_helpdesk_repository.dart";
import "../../data/repository_impl/raise_ticket_helpdesk_repository_impl.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "package:network/endpoints/common/error_response.dart";

part "helpdesk_create_ticket_event.dart";

part "helpdesk_create_ticket_state.dart";

class RaiseTicketHelpDeskBloc extends Bloc<HelpDeskEvent, HelpDeskLoadedState> {
  var data = RaiseATicketData();
  late RaiseTicketHelpdeskRepository repository;
  late UserInfoRepository userInfoRepository;
  int count = 0;

  RaiseTicketHelpDeskBloc(
      {RaiseTicketHelpdeskRepository? helpdeskRepository,
      UserInfoRepository? userInfoRepository})
      : super(HelpDeskLoadedState()) {
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    repository = helpdeskRepository ??
        RaiseTicketHelpdeskRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            helpdeskCreateTicketApi:
                RaiseHelpdeskTicketApi(CollectionNetworkClient().dio));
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
        key: ValueKey(count),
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
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setSelectedSubIssue(
      OnSelectedSubIssue event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.selectedSubIssue = event.selectedSubIssue;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _setMediaList(
      UpdateMediaList event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.files.addAll(event.fileList);
    emit(state.copyWith(
        data: data,
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _updateComments(
      OnCommentUpdated event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.comments = event.comments;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        key: ValueKey(count),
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
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _removeMediaItem(
      OnMediaItemRemoved event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    data.files.removeAt(event.index);
    emit(state.copyWith(
        data: data,
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.none));
  }

  Future<void> _submitEvent(
      OnSubmitEvent event, Emitter<HelpDeskLoadedState> emit) async {
    count++;
    emit(state.copyWith(
        isShowLoader: true,
        data: data,
        isReset: false,
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.loading));

    List<UploadAttachments> uploadAttachments = [];
    for (var image in data.files) {
      String base64Url = CommonUtils.getImageToBase64(image);
      String? fileType = CommonUtils.getFileExtension(image.path);
      String fileName = image.name;
      uploadAttachments.add(UploadAttachments(
          content: base64Url, extension: fileType, name: fileName));
    }

    UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();

    if (loggedInUserEmail?.isNotEmpty == true) {
      var request = HelpdeskCreateTicketRequestModel(
          email: userInfoEntity.emailId ?? "",
          applicationName: "FOS APP",
          subCategory1: data.selectedIssue,
          subCategory2: data.selectedSubIssue,
          briefDescription: data.comments.isEmpty ? "None" : data.comments,
          uploadTicketAttachmentsList: uploadAttachments);

      final Result<HelpdeskCreateTicketResponseModel> resultCreateTicket =
          await repository.createTicket(request);
      if (resultCreateTicket is Success<HelpdeskCreateTicketResponseModel>) {
        handleCreateTicketSuccess(emit, resultCreateTicket.data);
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
    data.issueList.addAll(
      MasterConfig.helpdeskIssueTypesDropDropdownList.map((entry) {
        return IssueSubIssueData(
          issueName: entry.value,
          subIssues: entry.children!.map((child) => child.value).toList(),
        );
      }),
    );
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
        key: ValueKey(count),
        status: HelpDeskCreateTicketStatus.failure));
  }

  void handleCreateTicketSuccess(Emitter<HelpDeskLoadedState> emit,
      HelpdeskCreateTicketResponseModel helpdeskCreateTicketResponseModel) {
    String ticketId =
        "SR-${helpdeskCreateTicketResponseModel.data?.serviceRequest?.id ?? ""}";
    data.ticketId = ticketId;
    _checkSubmitValid();
    emit(state.copyWith(
        data: data,
        isShowLoader: false,
        alert: RecordPtpAlert(
            image: AppAsset.application_success,
            title: kRaiseTicketSubmitSuccessMessage,
            description: kTicketId + ticketId),
        key: ValueKey(100),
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
