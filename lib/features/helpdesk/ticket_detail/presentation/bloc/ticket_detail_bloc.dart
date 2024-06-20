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
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../raise_ticket/data/model/helpdesk_create_ticket_request_model.dart";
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
  var data = TicketDetailAdditionalData();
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
    emit(state.copyWith(
      status: TicketDetailStateStatus.loading,
    ));

    final Result<TicketDetailResponseModel> result =
        await _ticketDetailRepository.fetchTicketDetail(
            ticketId: int.parse(event.ticketId));
    if (result is Success<TicketDetailResponseModel>) {
      emit(state.copyWith(
          additionalData: data,
          status: TicketDetailStateStatus.success,
          ticketDetailModel: result.data.data?.ticketDetail));
    } else {
      emit(state.copyWith(
        status: TicketDetailStateStatus.noDataFound,
      ));
    }
  }

  FutureOr<void> _onUpdateUserTicketDetail(
      UpdateTicketEvent event, Emitter<GetUserTicketDataState> emit) async {
    data.isSubmitEnabled = false;
    emit(state.copyWith(
        status: TicketDetailStateStatus.loading, additionalData: data));

    List<UploadAttachments> uploadAttachments = [];
    for (var image in data.files) {
      String base64Url = CommonUtils.getImageToBase64(image);
      String? fileType = CommonUtils.getFileExtension(image.path);
      String fileName = image.name;
      uploadAttachments.add(UploadAttachments(
          content: base64Url, extension: fileType, name: fileName));
    }

    final Result<TicketDetailUpdateResponseModel> result =
        await _ticketDetailRepository.updateTicketDetailData(
            ticketId: state.ticketDetailModel?.ticketId ?? "",
            ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
                description: data.comments,
                uploadTicketAttachmentsList: uploadAttachments));

    if (result is Success<TicketDetailUpdateResponseModel>) {
      data.isSubmitEnabled = false;
      data.comments = "";
      data.files = [];
      emit(
        state.copyWith(
          additionalData: data,
          ticketDetailModel: state.ticketDetailModel,
          status: TicketDetailStateStatus.updated,
          showMessage: result.data.data?.message,
        ),
      );
    } else {
      emit(state.copyWith(
        additionalData: data,
        ticketDetailModel: state.ticketDetailModel,
        status: TicketDetailStateStatus.updateFail,
      ));
    }
    emit(state.copyWith(
      additionalData: data,
      ticketDetailModel: state.ticketDetailModel,
      status: TicketDetailStateStatus.success,
    ));
  }

  void _onAddCommentDocumentClick(ViewCommetDocumentUploadEvent event,
      Emitter<GetUserTicketDataState> emit) {
    data.isExpanded = true;
    emit(state.copyWith(
      additionalData: data,
      ticketDetailModel: state.ticketDetailModel,
      status: TicketDetailStateStatus.addAdditionalData,
    ));
  }

  Future<void> _updateComments(
      OnCommentUpdated event, Emitter<GetUserTicketDataState> emit) async {
    count++;
    data.comments = event.comments;
    _checkSubmitValid();
    emit(state.copyWith(
        additionalData: data,
        key: ValueKey(count),
        ticketDetailModel: state.ticketDetailModel,
        status: TicketDetailStateStatus.addAdditionalData));
  }

  Future<void> _setMediaList(
      UpdateMediaList event, Emitter<GetUserTicketDataState> emit) async {
    count++;
    data.files.addAll(event.fileList);
    _checkSubmitValid();
    emit(state.copyWith(
        additionalData: data,
        ticketDetailModel: state.ticketDetailModel,
        key: ValueKey(count),
        status: TicketDetailStateStatus.addAdditionalData));
  }

  Future<void> _removeMediaItem(
      OnMediaItemRemoved event, Emitter<TicketDetailState> emit) async {
    count++;
    data.files.removeAt(event.index);
    _checkSubmitValid();
    emit(state.copyWith(
        additionalData: data,
        ticketDetailModel: state.ticketDetailModel,
        key: ValueKey(count),
        status: TicketDetailStateStatus.addAdditionalData));
  }

  void _checkSubmitValid() {
    bool isValid = false;
    if ((state.additionalData?.comments.isNotEmpty ?? false) ||
        (state.additionalData?.files.isNotEmpty ?? false)) {
      isValid = true;
    }
    data.isSubmitEnabled = isValid;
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
