import "dart:async";
import "dart:io";
import "dart:convert";
import "dart:typed_data";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/ticket_detail_api.dart";
import "../../data/model/ticket_detail_additonal_data_model.dart";
import "../../data/model/ticket_detail_response_model.dart";
import "../../data/model/ticket_detail_update_request_model.dart";
import "../../data/model/ticket_detail_update_response.dart";
import "../../data/repository_impl/ticket_detail_repository_impl.dart";
import "../../domain/repositories/ticket_detail_repository.dart";
part "ticket_detail_event.dart";
part "ticket_detail_state.dart";

class TicketDetailBloc extends Bloc<TicketDetailEvent, GetUserTicketDataState> {
  final TicketDetailRepository _ticketDetailRepository;
  // late TicketDetailAdditionalData ticketAdditionalData =
  //     TicketDetailAdditionalData();
  // late TicketDetail? ticketDetail;
  int count = 0;

  TicketDetailBloc({TicketDetailRepository? ticketDetailRepository})
      : _ticketDetailRepository = ticketDetailRepository ??
            TicketDetailRepositoryImpl(
                networkInfo: NetworkConnectivityInfo(),
                ticketDetailApi:
                    TicketDetailApi(CollectionNetworkClient().dio)),
        super(GetUserTicketDataState(status: TicketDetailStateStatus.initial)) {
    on<GetUserTicketDetailEvent>(_onFetchUserTicketDetail);
    on<UpdateTicketEvent>(_onUpdateUserTicketDetail);
    on<ViewCommetDocumentUploadEvent>(_onAddCommentDocumentClick);
    on<OnCommentUpdated>(_updateComments);
    on<UpdateMediaList>(_setMediaList);
    on<OnMediaItemRemoved>(_removeMediaItem);
  }

  FutureOr<void> _onFetchUserTicketDetail(GetUserTicketDetailEvent event,
      Emitter<GetUserTicketDataState> emit) async {
    state.additionalData.copyWith(isExpanded: false);
    // state.additionalData?.isExpanded = false;
    // ticketDetail = TicketDetail(
    //     intialComment: "Decrypted error response successful",
    //     ticketId: "",
    //     issueSubType: "Technical error",
    //     issueType: "Deep technical error",
    //     createdOn: "23 May 2023",
    //     attachments: [
    //       Attachments(name: "pexels-pixabay-47367.jpg", attachmentUrl: ""),
    //       Attachments(name: "aadhar-pixabay-47367.jpg", attachmentUrl: "")
    //     ],
    //     status: "Open");

    emit(state.copyWith(
        additionalData: state.additionalData,
        status: TicketDetailStateStatus.success,
        ticketDetailModel: TicketDetail(
            intialComment: "Decrypted error response successful",
            ticketId: "",
            issueSubType: "Technical error",
            issueType: "Deep technical error",
            createdOn: "23 May 2023",
            attachments: [
              Attachments(name: "pexels-pixabay-47367.jpg", attachmentUrl: ""),
              Attachments(name: "aadhar-pixabay-47367.jpg", attachmentUrl: "")
            ],
            status: "Open")));

    // emit(state.copyWith(
    //   status: TicketDetailStateStatus.loading,
    // ));

    // final Result<TicketDetailResponseModel> result =
    //     await _ticketDetailRepository.fetchTicketDetail(
    //         ticketId: event.ticketId);
    // if (result is Success<TicketDetailResponseModel>) {
    //   ticketAdditionalData.isExpanded = false;

    //   // ticketDetail = result.data.data;
    //   emit(state.copyWith(
    //       additionalData: ticketAdditionalData,
    //       status: TicketDetailStateStatus.success,
    //       ticketDetailModel: result.data.data));
    // } else {
    //   emit(state.copyWith(
    //     status: TicketDetailStateStatus.noDataFound,
    //   ));
    // }
  }

  FutureOr<void> _onUpdateUserTicketDetail(
      UpdateTicketEvent event, Emitter<GetUserTicketDataState> emit) async {
    emit(state.copyWith(
      status: TicketDetailStateStatus.loading,
    ));
    // List<dynamic>? attachment;
    // if (ticketAdditionalData.files.isNotEmpty) {
    //   attachment = [];
    //   for (var file in ticketAdditionalData.files) {
    //     attachment.add(await imageToBase64(file));
    //   }
    // }

    // final Result<TicketDetailUpdateResponseModel> result =
    //     await _ticketDetailRepository.updateTicketDetailData(
    //         ticketId: ticketDetail?.ticketId ?? "",
    //         ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
    //           description: ticketAdditionalData.comments,
    //           attachments: attachment,
    //         ));

    // if (result is Success<TicketDetailUpdateResponseModel>) {
    //   emit(state.copyWith(
    //       ticketDetailModel: state.ticketDetailModel,
    //       status: TicketDetailStateStatus.updated,
    //       showMessage: result.data.data));
    // } else {
    //   emit(state.copyWith(
    //     ticketDetailModel: ticketDetail,
    //     status: TicketDetailStateStatus.updateFail,
    //   ));
    // }
  }

  void _onAddCommentDocumentClick(ViewCommetDocumentUploadEvent event,
      Emitter<GetUserTicketDataState> emit) {
    // ticketAdditionalData.isExpanded
    // state.copyWith(
    //     additionalData: state.additionalData.copyWith(isExpanded: true));
    emit(state.copyWith(
      additionalData: state.additionalData.copyWith(isExpanded: true),
      ticketDetailModel: state.ticketDetailModel,
      status: TicketDetailStateStatus.addAdditionalData,
    ));
  }

  Future<void> _updateComments(
      OnCommentUpdated event, Emitter<GetUserTicketDataState> emit) async {
    count++;
    state.additionalData.copyWith(comments: event.comments);
    // ticketAdditionalData.copyWith(comments: event.comments);
    _checkSubmitValid();
    emit(state.copyWith(
        additionalData: state.additionalData,
        key: ValueKey(count),
        ticketDetailModel: state.ticketDetailModel,
        status: TicketDetailStateStatus.addAdditionalData));
  }

  Future<void> _setMediaList(
      UpdateMediaList event, Emitter<GetUserTicketDataState> emit) async {
    count++;
    // final file = state.additionalData.files.addAll(event.fileList);
    // state.additionalData.files.addAll(event.fileList);
    // ticketAdditionalData.files.addAll(event.fileList);

    state.additionalData.copyWith(files: event.fileList);
    _checkSubmitValid();
    emit(state.copyWith(
        additionalData: state.additionalData,
        ticketDetailModel: state.ticketDetailModel,
        key: ValueKey(count),
        status: TicketDetailStateStatus.addAdditionalData));
  }

  Future<void> _removeMediaItem(
      OnMediaItemRemoved event, Emitter<TicketDetailState> emit) async {
    count++;
    state.additionalData.files.removeAt(event.index);
    // ticketAdditionalData.files.removeAt(event.index);
    _checkSubmitValid();
    emit(state.copyWith(
        additionalData: state.additionalData,
        ticketDetailModel: state.ticketDetailModel,
        key: ValueKey(count),
        status: TicketDetailStateStatus.addAdditionalData));
  }

  void _checkSubmitValid() {
    bool isValid = true;
    if (state.additionalData.comments.isEmpty ||
        state.additionalData.files.isEmpty) {
      isValid = false;
    }

    // ticketAdditionalData.isSubmitEnabled = isValid;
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
