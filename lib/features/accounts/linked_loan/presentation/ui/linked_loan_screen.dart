import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/filter_chip/filter_chip_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/components/filter/domain/category_entity.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../account_details/domain/entities/linked_loan_entity.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "components/linked_loan_card_widget.dart";
import "../bloc/linked_loan_bloc.dart";
import "components/linked_loan_contact_bottom_sheet.dart";
import "components/linked_loan_header_widget.dart";

class LinkedLoanScreen extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  const LinkedLoanScreen({super.key, required this.accountDetailsEntity});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => LinkedLoanBloc()
              ..add(LinkedLoanInitialEvent(accountDetailsEntity))),
        BlocProvider(create: (context) => CloudTelephonyBloc()),
      ],
      child: LinkedLoanView(
        accountDetailsEntity: accountDetailsEntity,
      ),
    );
  }
}

class LinkedLoanView extends StatefulWidget {
  final AccountDetailsEntity accountDetailsEntity;
  const LinkedLoanView({super.key, required this.accountDetailsEntity});

  @override
  State<LinkedLoanView> createState() => _LinkedLoanViewState();
}

class _LinkedLoanViewState extends State<LinkedLoanView> {
  TimerService? timerService;

  @override
  void initState() {
    super.initState();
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

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
      listener: (context, state) {
        if (state.status == CloudTelephonyStateStatus.contactListBottomSheet) {
          showContactListBottomSheet(context, state.contactNumberListEntity);
        } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
          context.showSnackBarView((state.message?.isNotEmpty ?? false)
              ? state.message.toString()
              : context
                  .collectionCommonLocalization.noContactDetailFoundMessage);
        } else if (state.status == CloudTelephonyStateStatus.callStarted) {
          if (timerService == null) {
            timerService = TimerService();
          }
          _showCallInProgress(
              context.allocatedAccountLocalization.callInProgressText, context);
          timerService?.startTimer(
              () =>
                  _timerCallBack(buildContext: context, callerId: state.callId),
              AllocatedAccountsConstants.kFrequencyForPeriodicCall);
        } else if (state.status == CloudTelephonyStateStatus.callInProgress) {
        } else if (state.status == CloudTelephonyStateStatus.callNotConnected) {
          _stopTimer();
          Navigator.pop(context);
          context.showSnackBarView(state.message.toString());
        } else if (state.status == CloudTelephonyStateStatus.callCompleted) {
          _stopTimer();
          Navigator.pop(context);
        } else if (state.status ==
            CloudTelephonyStateStatus.callStatusFailure) {
          _stopTimer();
          Navigator.pop(context);
          if (state.hasMultipleContactNumbers ?? false) {
            showContactListBottomSheet(context, state.contactNumberListEntity);
          } else {}
        }
      },
      child: BlocConsumer<LinkedLoanBloc, LinkedLoanState>(
          listener: (context, state) {
        switch (state.status) {
          case LinkedLoanStatus.failure:
            CommonUtils.showSnackBar(state.errorMessage, context);
            break;
          default:
            break;
        }
      }, builder: (context, state) {
        return Scaffold(
          backgroundColor: context.getColor(AppColor.primary_background_white),
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              context.allocatedAccountLocalization.linkedLoanDetailsLabelText,
              style: AppFonts.georamaMedium16,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              IconButton(
                icon: Icon(
                  FOSIcons.search_icon,
                  size: Constants.kSize16,
                  color: context.getColor(AppColor.primary_dark_grey),
                  semanticLabel: AllocatedAccountsConstants.kSearchIconLabel,
                ),
                onPressed: () {},
              ),
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.raiseATicketText,
                    context.allocatedAccountLocalization.addContactNumberText,
                    context.allocatedAccountLocalization.addAddressText
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        break;
                    }
                  }),
            ],
            leadingIcon: IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          body: state.status == LinkedLoanStatus.loading
              ? Center(child: CustomLoadingIndicator())
              : Column(
                  children: [
                    LinkedLoanHeaderWidget(
                      headerTitle: widget
                              .accountDetailsEntity.customerDetailsEntity
                              ?.name() ??
                          "",
                      headerSubTitle:
                          "Total # of Accounts: ${state.linkedLoanDataEntity?.totalNoOfAccounts ?? 0}",
                      onCallClick: () {
                        context.read<CloudTelephonyBloc>().add(
                            DecideOnlineCallEvent(
                                contactNumberEntity: [ ContactNumberEntity(
                                    id: 1,
                                    phoneNumber: "9898989898",
                                    type: "PRIMARYMOBILENO",
                                    isInvalidContactNumber: false)],
                                hpaNumber:
                                    widget.accountDetailsEntity.hpaNumber ??
                                        ""));
                      },
                      onLocationClick: () {},
                    ),
                    Visibility(
                      visible:
                          true, //TODO: Based Search Icon click handle this visibility
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: Constants.kPadding20,
                            left: Constants.kPadding10,
                            bottom: Constants.kPadding10),
                        child: FilterChipWidget(
                            state.filterListWithSelectedItems,
                            state.collectionStatusList,
                            state.selectedFilterCount,
                            state.searchFilterModel, (selectedFilterClosure) {
                          getSelectedFilterClosure(
                              context, selectedFilterClosure);
                        }, (selectedFilterList) {
                          applyFiltersClosure(context, selectedFilterList);
                        }, () {
                          onCloseFilter(context);
                        }),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount:
                            state.linkedLoanDataEntity?.linkedLoans?.length ??
                                0,
                        itemBuilder: (BuildContext context, int index) {
                          if (state.linkedLoanDataEntity?.linkedLoans
                                  ?.isNotEmpty ??
                              false) {
                            return LinkedLoanCardWidget(
                                linkedLoanItem: state
                                    .linkedLoanDataEntity!.linkedLoans![index]);
                          } else {
                            return IgnorePointer();
                          }
                        },
                      ),
                    )
                  ],
                ),
        );
      }),
    );
  }

  void getSelectedFilterClosure(
      BuildContext context, SubCategoryEntity selectedCategory) {
    SubCategoryEntity selectedChip = selectedCategory;
    context.read<LinkedLoanBloc>().add(UpdateSelectedChipEvent(selectedChip));
  }

  void applyFiltersClosure(
      BuildContext context, List<CategoryEntity> selectedFilterList) {
    context
        .read<LinkedLoanBloc>()
        .add(UpdateDataOnApplyFilterListEvent(selectedFilterList));
  }

  void onCloseFilter(BuildContext context) {
    context.read<LinkedLoanBloc>().add(FilterRefreshEvent());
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
        return LinkedLoanContactBottomSheet(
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
}
