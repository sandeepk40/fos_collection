import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:storage/storage_manager.dart";
import "package:table_calendar/table_calendar.dart";
import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../widgets/offline_widget.dart";
import "../../my_calendar_widget_keys.dart";
import "../bloc/my_calendar_bloc.dart";
import "components/calendar_accounts_list_widget.dart";
import "../../../../core/components/calendar/calendar_widget.dart";
import "../../../../core/components/calendar/toggle_button_calendar_widget.dart";
import "components/reportees_bottom_sheet_widget.dart";
import "my_calendar_screen_actions.dart";

class MyCalendarScreen extends StatelessWidget {
  final MyCalendarScreenActions? calendarScreenActions;

  MyCalendarScreen({this.calendarScreenActions});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                MyCalendarBloc()..add(IntialHeatIntensityApiEvent())),
        BlocProvider(create: (context) => CloudTelephonyBloc()),
      ],
      child: CalendarView(
        calendarScreenActions:
            calendarScreenActions ?? MyCalendarScreenActions(),
      ),
    );
  }
}

class CalendarView extends StatefulWidget {
  final MyCalendarScreenActions? calendarScreenActions;

  CalendarView({this.calendarScreenActions});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  TimerService? timerService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: MyCalendarWidgetKeys.scaffold,
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: BlocBuilder<MyCalendarBloc, MyCalendarDataState>(
            builder: (context, state) {
              if (state.userInfoEntity != null &&
                  state.userInfoEntity!.isSupervisor()) {
                return Padding(
                  key: MyCalendarWidgetKeys.reporteesView,
                  padding: const EdgeInsets.only(left: Constants.kSize4),
                  child: InkWell(
                    key: MyCalendarWidgetKeys.dropDownReportee,
                    onTap: () {
                      if (state.isConnected ?? true) {
                        _showBottomSheetReportees(
                            context, state, widget.calendarScreenActions);
                      }
                    },
                    child: Row(
                      children: [
                        Text(
                          state.selectedReportee != null
                              ? state.selectedReportee?.sapCode != null
                                  ? "${context.dispositionAndDepositionLocalization.calendar} (${state.selectedReportee?.name})"
                                  : context
                                      .collectionCommonLocalization.myCalendar
                              : context.collectionCommonLocalization.myCalendar,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(width: Constants.kSize4),
                        Center(
                          child: Icon(
                              color: state.isConnected ?? true
                                  ? AppColors.primaryDarkBlack
                                  : AppColors.primaryDisabledGrey,
                              FOSIcons.drop_down_down_arrow),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.only(left: Constants.kSize4),
                  child: Text(
                    context.collectionCommonLocalization.myCalendar,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                );
              }
            },
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          leadingIcon: IconButton(
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
            ),
            onPressed: () {
              widget.calendarScreenActions?.onBackButtonTap();
            },
          ),
          trailingIcons: <Widget>[
            Padding(
              padding: const EdgeInsets.only(right: Constants.kSize20),
              child: BlocConsumer<MyCalendarBloc, MyCalendarDataState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return ToggleButtonCalendarWidget(
                    key: MyCalendarWidgetKeys.toggleButton,
                    selectedToggle:
                        state.toggleCalendarFormat == CalendarFormat.week
                            ? [true, false]
                            : [false, true],
                    onToggleSelectioncallback: (value) async {
                      if (state.isConnected == true) {
                        widget.calendarScreenActions?.onChangeCalendarFormat(
                            context: context,
                            isToggle: true,
                            toggleCalendarformat: value == 0
                                ? CalendarFormat.week
                                : CalendarFormat.month);
                      }
                    },
                  );
                },
              ),
            )
          ],
        ),
        body: MultiBlocListener(
          listeners: [
            BlocListener<MyCalendarBloc, MyCalendarDataState>(
                listener: (context, state) {}),
            BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
              listener: (context, state) {
                if (state.status ==
                    CloudTelephonyStateStatus.contactListBottomSheet) {
                  showContactListBottomSheet(
                      context, state.contactNumberListEntity);
                } else if (state.status ==
                    CloudTelephonyStateStatus.noDataFound) {
                  context.showSnackBarView(state.message.toString());
                } else if (state.status ==
                    CloudTelephonyStateStatus.callStarted) {
                  if (timerService == null) {
                    timerService = TimerService();
                  }
                  _showCallInProgress(
                      context.allocatedAccountLocalization.callInProgressText);
                  timerService?.startTimer(
                      () => _timerCallBack(
                          buildContext: context, callerId: state.callId),
                      AllocatedAccountsConstants.kFrequencyForPeriodicCall);
                } else if (state.status ==
                    CloudTelephonyStateStatus.callInProgress) {
                } else if (state.status ==
                    CloudTelephonyStateStatus.callNotConnected) {
                  _stopTimer();
                  Navigator.pop(context);
                  context.showSnackBarView(state.message.toString());
                } else if (state.status ==
                    CloudTelephonyStateStatus.callCompleted) {
                  _stopTimer();
                  Navigator.pop(context);
                  _navigateToRecordPTP(state.hpaNumber ?? "");
                } else if (state.status ==
                    CloudTelephonyStateStatus.callStatusFailure) {
                  _stopTimer();
                  Navigator.pop(context);
                  if (state.hasMultipleContactNumbers ?? false) {
                    showContactListBottomSheet(
                        context, state.contactNumberListEntity);
                  } else {
                    _navigateToRecordPTP(state.hpaNumber ?? "");
                  }
                }
              },
            ),
          ],
          child: BlocConsumer<MyCalendarBloc, MyCalendarDataState>(
              listener: (context, state) {
            if (state.myCalendarScreenStatus ==
                MyCalendarScreenStatus.allocatedAccountsFailure) {
              context.showSnackBarView(
                  state.errorMessage ??
                      context.collectionCommonLocalization.failureText,
                  key: MyCalendarWidgetKeys.failureSnakbar);
            }
          }, builder: (context, state) {
            return Column(
              children: [
                state.isConnected ?? true
                    ? SizedBox()
                    : OfflineWidget(localStorage: Storage.localManager),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(Constants.kSize20),
                        child: CalendarWidget(
                          highIntensityDates: state.highIntensityDates,
                          lowIntensityDates: state.lowIntensityDates,
                          isOffline: !(state.isConnected ?? true),
                          onMonthChanged: (month) {
                            widget.calendarScreenActions
                                ?.onChangeCalendarMonth(context: context);
                          },
                          key: MyCalendarWidgetKeys.calendarView,
                          selectedDate: state.selectedDate,
                          rangeStartDate: state.rangeStartDate,
                          rangeEndDate: state.rangeEndDate,
                          onRangeSelection: (startDate, endDate) {
                            widget.calendarScreenActions
                                ?.callActivitiesCalendarApiEvent(context,
                                    startDate: startDate, endDate: endDate);
                          },
                          onSingleDaySelection: (selectedDate) {
                            widget.calendarScreenActions
                                ?.callAllocatedAccountApiEvent(context,
                                    date: selectedDate);
                          },
                          isUpdateCalendar: state.isUpdateCalendar,
                          calendarFormat: state.currentCalendarFormat,
                          availableFormats: {
                            CalendarFormat.week:
                                context.collectionCommonLocalization.day,
                            CalendarFormat.month:
                                context.collectionCommonLocalization.week,
                          },
                          selectedCalendarFormat: state.toggleCalendarFormat,
                        ),
                      ),
                      Expanded(
                        child: CalendarAccountsListWidget(
                          state: state,
                          key: MyCalendarWidgetKeys.calendarListingView,
                          myCalendarScreenActions: widget.calendarScreenActions,
                          calendarFormat: state.currentCalendarFormat,
                          onFormatChanged: (calendarFormat) {
                            widget.calendarScreenActions
                                ?.onChangeCalendarFormat(
                                    isToggle: false,
                                    context: context,
                                    currentCalendarFormat: calendarFormat);
                          },
                        ),
                        // child: _PeopleDraggableSheet(onFormatChanged: onFormatChanged),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ));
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

  void _showCallInProgress(String message) {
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

  void _showBottomSheetReportees(
      BuildContext buildContext,
      MyCalendarDataState myCalendarDataState,
      MyCalendarScreenActions? myCalendarScreenActions) {
    showModalBottomSheet<dynamic>(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      context: buildContext,
      builder: (context) {
        return ReposteesBottomSheetWidget(
          key: MyCalendarWidgetKeys.bottomSheetReportee,
          reportees: myCalendarDataState.reporteeEntity ?? [],
          viewCalendar: (reporteeDetails) {
            Navigator.of(buildContext).pop();
            myCalendarScreenActions?.callIntialHeatIntensityApiEvent(
                buildContext,
                reporteeDetailsEntity: reporteeDetails);
          },
          selectedReportee: myCalendarDataState.selectedReportee,
        );
      },
    );
  }

  void _stopTimer() {
    timerService?.cancelTimer();
  }

  void _timerCallBack({required BuildContext buildContext, String? callerId}) {
    buildContext
        .read<CloudTelephonyBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(hpaNumber: hpaNumber);
    }));
  }
}
