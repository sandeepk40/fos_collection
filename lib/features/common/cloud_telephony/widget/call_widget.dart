import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../bloc/cloud_telephony_bloc.dart";

class CallWidget extends StatelessWidget {
  const CallWidget(
      {super.key,
      required this.contactNumberEntity,
      required this.hpaNumber,
      this.isCircleCallButton = true});
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  final bool isCircleCallButton;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CloudTelephonyBloc(),
      child: CallButtonWidget(
        contactNumberEntity: contactNumberEntity,
        hpaNumber: hpaNumber,
        isCircleCallButton: isCircleCallButton,
      ),
    );
  }
}

class CallButtonWidget extends StatelessWidget {
  CallButtonWidget(
      {super.key,
      required this.contactNumberEntity,
      required this.hpaNumber,
      this.isCircleCallButton = true});
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  final bool isCircleCallButton;
  TimerService? timerService;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CloudTelephonyBloc, CloudTelephonyDataState>(
      listener: (context, state) {
        if (state.status == CloudTelephonyStateStatus.contactListBottomSheet) {
          showContactListBottomSheet(context, state.contactNumberListEntity);
        } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
          context.showSnackBarView(state.message.toString());
        } else if (state.status == CloudTelephonyStateStatus.callStarted) {
          if (timerService == null) {
            timerService = TimerService();
          }
          timerService?.startTimer(
              () =>
                  _timerCallBack(buildContext: context, callerId: state.callId),
              AllocatedAccountsConstants.kFrequencyForPeriodicCall);
          _showCallInProgress(
              context.allocatedAccountLocalization.callInProgressText, context);
        } else if (state.status == CloudTelephonyStateStatus.callInProgress) {
        } else if (state.status == CloudTelephonyStateStatus.callCompleted) {
          _stopTimer();
          Navigator.pop(context);
          _navigateToRecordPTP(state.hpaNumber ?? "");
        } else if (state.status ==
            CloudTelephonyStateStatus.callStatusFailure) {
          _stopTimer();
          Navigator.pop(context);
          if (state.hasMultipleContactNumbers ?? false) {
            showContactListBottomSheet(context, state.contactNumberListEntity);
          } else {
            _navigateToRecordPTP(state.hpaNumber ?? "");
          }
        }
      },
      builder: (context, state) {
        return isCircleCallButton
            ? Stack(
                children: [
                  Positioned(
                    right: Constants.kPadding30,
                    top: Constants.kPadding16,
                    child: RawMaterialButton(
                      shape: const CircleBorder(),
                      fillColor: context.getColor(AppColor.primary_white),
                      constraints: const BoxConstraints.tightFor(
                        width: Constants.kSize36,
                        height: Constants.kSize36,
                      ),
                      child: Icon(
                        FOSIcons.phone_icon,
                        color: context.getColor(AppColor.secondary_blue),
                        size: Constants.kSize18,
                      ),
                      onPressed: () {
                        context.read<CloudTelephonyBloc>().add(
                            DecideOnlineCallEvent(
                                contactNumberEntity: contactNumberEntity,
                                hpaNumber: hpaNumber));
                      },
                    ),
                  ),
                ],
              )
            : InkWell(
                onTap: () {
                  context.read<CloudTelephonyBloc>().add(DecideOnlineCallEvent(
                      contactNumberEntity: contactNumberEntity,
                      hpaNumber: hpaNumber));
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(
                      FOSIcons.phone_icon,
                      color: context.getColor(AppColor.primary_shadow_black),
                      size: Constants.kSize16,
                    ),
                    const SizedBox(
                      height: Constants.kSize8,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        kCall,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ), // <-- Text
                  ],
                ),
              );
      },
    );
  }

  void showContactListBottomSheet(BuildContext buildContext,
      List<ContactNumberEntity> contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: buildContext,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            buildContext.read<CloudTelephonyBloc>().add(
                OnlineOfflineContactsCallEvent(
                    selectedContactNumber: selectContact.toString()));
          },
        );
      },
    );
  }

  void _timerCallBack({required BuildContext buildContext, String? callerId}) {
    buildContext
        .read<CloudTelephonyBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

  void _showCallInProgress(String message, BuildContext context) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(hpaNumber: hpaNumber);
    }));
  }

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }
}
