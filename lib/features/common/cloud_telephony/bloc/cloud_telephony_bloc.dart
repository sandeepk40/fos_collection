import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:url_launcher/url_launcher.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../network/network_service.dart";
import "../../account/data/datasource/remote/call_status_api.dart";
import "../../account/data/datasource/remote/online_call_api.dart";
import "../../account/data/repository_imp/call_status_repository_impl.dart";
import "../../account/data/repository_imp/online_call_repository_impl.dart";
import "../../account/domain/entities/call_status_entity.dart";
import "../../account/domain/repositories/call_status_repository.dart";
import "../../account/domain/repositories/online_call_repository.dart";

part "cloud_telephony_event.dart";
part "cloud_telephony_state.dart";

class CloudTelephonyBloc
    extends Bloc<CloudTelephonyEvent, CloudTelephonyDataState> {
  late OnlineCallRepository onlineCallRepository;
  late NetworkConnectivityInfo connectivityInfo;
  late CallStatusRepository callStatusRepository;
  int counter = 0;

  CloudTelephonyBloc(
      {OnlineCallRepository? onlineCallRepo,
      CallStatusRepository? callStatusRepository,
      NetworkConnectivityInfo? connectivityInfo})
      : super(CloudTelephonyDataState(
            status: CloudTelephonyStateStatus.initial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    onlineCallRepository = onlineCallRepo ??
        OnlineCallRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            onlineCallApi: OnlineCallApi(CollectionNetworkClient().dio));
    this.callStatusRepository = callStatusRepository ??
        CallStatusRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            callStatusInfoApi: CallStatusApi(CollectionNetworkClient().dio));

    on<DecideOnlineCallEvent>(_selectContactsForCall);
    on<OnlineOfflineContactsCallEvent>(_selectOnlineOfflineCall);
    on<OnlineCallStatusEvent>(_onCallStatusMethod);
  }

  FutureOr<void> _selectOnlineOfflineCall(OnlineOfflineContactsCallEvent event,
      Emitter<CloudTelephonyDataState> emit) async {
    await _selectOnlineOfflineCallType(event.selectedContactNumber, emit);
  }

  FutureOr<void> _selectContactsForCall(DecideOnlineCallEvent event,
      Emitter<CloudTelephonyDataState> emit) async {
    List<ContactNumberEntity> validPhoneNumberList = [];
    validPhoneNumberList = event.contactNumberEntity
        .where((element) => element.phoneNumber?.isNotEmpty == true)
        .toList();
    bool hasMultipleContactNumbers = validPhoneNumberList.length > 1;
    if (validPhoneNumberList.isEmpty) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          hpaNumber: event.hpaNumber,
          contactNumberListEntity: validPhoneNumberList,
          status: CloudTelephonyStateStatus.noDataFound));
    } else if ((validPhoneNumberList.length == 1) &&
        !(validPhoneNumberList
            .any((element) => element.isInvalidContactNumber ?? false))) {
      await _selectOnlineOfflineCallType(
          validPhoneNumberList[0].phoneNumber!, emit);
    } else {
      emit(state.copyWith(
          key: ValueKey(counter++),
          hpaNumber: event.hpaNumber,
          hasMultipleContactNumbers: hasMultipleContactNumbers,
          contactNumberListEntity: validPhoneNumberList,
          status: CloudTelephonyStateStatus.contactListBottomSheet));
    }

    /*bool hasMultipleContactNumbers1 =
        _checkForNumberOfContacts(event.contactNumberEntity) > 1;
    if (_checkForNumberOfContacts(event.contactNumberEntity) == 1) {
      var selectedValue = event.contactNumberEntity
          .firstWhere((element) => element.phoneNumber?.isNotEmpty == true)
          .phoneNumber;
      if (event.contactNumberEntity
          .any((element) => element.isInvalidContactNumber ?? false)) {
        _updateContactNumberListEntity(event);
        emit(state.copyWith(
            key: ValueKey(counter++),
            hpaNumber: event.hpaNumber,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            contactNumberListEntity: contactNumberListEntity,
            status: CloudTelephonyStateStatus.contactListBottomSheet));
        return;
      }
      await _selectOnlineOfflineCallType(selectedValue!, emit);
    } else if (hasMultipleContactNumbers) {
      _updateContactNumberListEntity(event);
      emit(state.copyWith(
          key: ValueKey(counter++),
          hpaNumber: event.hpaNumber,
          hasMultipleContactNumbers: hasMultipleContactNumbers,
          contactNumberListEntity: contactNumberListEntity,
          status: CloudTelephonyStateStatus.contactListBottomSheet));
    } else {
      emit(state.copyWith(
          key: ValueKey(counter++),
          hpaNumber: event.hpaNumber,
          contactNumberListEntity: contactNumberListEntity,
          status: CloudTelephonyStateStatus.noDataFound));
    }*/
  }

  /*void _updateContactNumberListEntity(DecideOnlineCallEvent event) {
    contactNumberListEntity.clear();
    List<ContactNumberEntity> tempContactList = [];
    tempContactList.addAll(event.contactNumberEntity);
    tempContactList
        .retainWhere((element) => element.phoneNumber?.isNotEmpty ?? false);
    contactNumberListEntity.addAll(tempContactList);
  }

  int _checkForNumberOfContacts(List<ContactNumberEntity> contactNumberEntity) {
    int contactCount = 0;
    for (var list in contactNumberEntity) {
      if (list.phoneNumber?.isNotEmpty == true) {
        contactCount++;
      }
    }
    return contactCount;
  }*/

  FutureOr<void> _selectOnlineOfflineCallType(
      String contactNumber, Emitter<CloudTelephonyDataState> emit) async {
    var networkInfo = await _getNetworkStatus();
    if (networkInfo == false) {
      var parsedUrl = Uri.parse(kPhoneCallAction + contactNumber);
      await launchUrl(parsedUrl);
    } else {
      if ((loggedInUserMobileNumber ?? "").isNotEmpty) {
        await _onlineCallClick(contactNumber, loggedInUserMobileNumber!, emit);
      } else {
        emit(state.copyWith(
            key: ValueKey(counter++),
            message: noAgentDetailFound,
            status: CloudTelephonyStateStatus.noDataFound));
      }
    }
  }

  FutureOr<void> _onlineCallClick(String customerNumber, String agentNumber,
      Emitter<CloudTelephonyDataState> emit) async {
    emit(state.copyWith(status: CloudTelephonyStateStatus.callFunctionLoading));
    final result = await onlineCallRepository.requestOnlineCall(
        customerNumber: customerNumber, agentNumber: agentNumber);
    if (result is Success<CallStatusEntity>) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          callId: result.data.callId,
          message: result.data.message ?? kCallPlaced,
          status: CloudTelephonyStateStatus.callStarted));
      await _getCallStatusApi(result.data.callId, emit);
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          message: kFailedText,
          status: CloudTelephonyStateStatus.callFailure));
    }
  }

  FutureOr<void> _onCallStatusMethod(OnlineCallStatusEvent event,
      Emitter<CloudTelephonyDataState> emit) async {
    await _getCallStatusApi(event.callerId, emit);
  }

  FutureOr<void> _getCallStatusApi(
      String? callerId, Emitter<CloudTelephonyDataState> emit) async {
    final Result<CallStatusEntity> result =
        await callStatusRepository.getCallStatus(callerId: callerId);
    if (result is Success<CallStatusEntity>) {
      if (result.data.status == kCallStarted) {
        emit(state.copyWith(
            key: ValueKey(counter++),
            message: result.data.message,
            status: CloudTelephonyStateStatus.callInProgress));
      } else if (result.data.status == kCallCompleted) {
        emit(state.copyWith(
            key: ValueKey(counter++),
            message: result.data.message,
            status: CloudTelephonyStateStatus.callCompleted));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          key: ValueKey(counter++),
          message: kFailedText,
          status: CloudTelephonyStateStatus.callStatusFailure));
    }
  }

  Future<bool> _getNetworkStatus() async {
    return connectivityInfo.isConnected();
  }
}
