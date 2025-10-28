import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:visibility_detector/visibility_detector.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../common/contacts_hpa_search/presentation/ui/contacts_hpa_search_screen.dart";
import "../../../common/services/domain/repository/battery_manager.dart";
import "../../../common/utils/battery_status_dialog_helper.dart";
import "../../../disposition/history/presentation/bloc/disposition_history_bloc.dart";
import "../../../disposition/history/presentation/ui/disposition_history_screen.dart";
import "../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../payment/presentation/ui/payment_screen.dart";

import "../../../sme/features/disposition/sme_record_ptp/presentation/ui/sme_record_ptp_screen.dart";
import "../bloc/hpa_search_bloc.dart";

class HpaSearchScreen extends StatefulWidget {
  final NavigationFrom? navigationFrom;

  HpaSearchScreen({this.navigationFrom});

  @override
  State<HpaSearchScreen> createState() => _HpaSearchScreenState();
}

class _HpaSearchScreenState extends State<HpaSearchScreen> {
  @override
  Widget build(BuildContext context) {
    var key = Key("HpaSearchScreen-Payment-VD-key");
    if (widget.navigationFrom == NavigationFrom.ptpMomBottomTab ||
        widget.navigationFrom == NavigationFrom.smePtpMomBottomTab) {
      key = Key("HpaSearchScreen-Deposition-VD-key");
    }
    return VisibilityDetector(
      key: key,
      onVisibilityChanged: (VisibilityInfo info) {
        if (info.visibleFraction == 1) {
          context.read<HpaSearchBloc>().add(GetBatteryLevelHpaSearchEvent());
        }
      },
      child: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          key: const ValueKey("k_hpa_search_scaffold"),
          resizeToAvoidBottomInset: true,
          appBar: AppBarFullScreenWidget(
            titleWidget: Padding(
              padding: const EdgeInsets.only(left: Constants.kSize20),
              child: Text(
                widget.navigationFrom == NavigationFrom.ptpMomBottomTab ||
                        widget.navigationFrom ==
                            NavigationFrom.smePtpMomBottomTab
                    ? context.collectionCommonLocalization.recordPTPOrMOMText
                    : context.collectionCommonLocalization.paymentBottomBarText,
                style: AppFonts.georamaMedium16,
              ),
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              BlocConsumer<HpaSearchBloc, HpaSearchDataState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return kebabMenuButton(
                      key: GlobalKey(),
                      menuOptions: widget.navigationFrom ==
                              NavigationFrom.ptpMomBottomTab
                          ? [
                              MenuOptionModel(
                                  menuType: MenuOptions.viewPtpMomHistory,
                                  isEnabled:
                                      state.isOffline ?? false ? false : true,
                                  index: 0),
                              MenuOptionModel(
                                  menuType: MenuOptions.addContactNumber,
                                  isEnabled:
                                      state.isOffline ?? false ? false : true,
                                  index: 1),
                              MenuOptionModel(
                                  menuType: MenuOptions.addAddress,
                                  isEnabled:
                                      state.isOffline ?? false ? false : true,
                                  index: 2),
                              MenuOptionModel(
                                  menuType: MenuOptions.helpDesk,
                                  isEnabled: true,
                                  index: 3),
                            ]
                          : [
                              MenuOptionModel(
                                  menuType: MenuOptions.helpDesk,
                                  isEnabled: true,
                                  index: 0),
                            ],
                      popList: [],
                      onItemSelected: (onItemSelected) {
                        switch (onItemSelected) {
                          case 0:
                            {
                              widget.navigationFrom ==
                                      NavigationFrom.ptpMomBottomTab
                                  ? collectionGlobalNavigatorKey.currentState
                                      ?.push(MaterialPageRoute(
                                          settings: RouteSettings(
                                              name: AppRouteNames
                                                  .dispositionHistoryScreen),
                                          builder: (buildContext) {
                                            return BlocProvider(
                                              create: (buildContext) =>
                                                  DispositionHistoryBloc()
                                                    ..add(IntialDataEvent()),
                                              child: DispositionHistoryScreen(),
                                            );
                                          }))
                                  : collectionGlobalNavigatorKey.currentState
                                      ?.push(MaterialPageRoute(
                                          settings: RouteSettings(
                                              name: AppRouteNames
                                                  .raiseATicketScreen),
                                          builder: (context) {
                                            return RaiseATicketScreen();
                                          }));
                            }
                            break;
                          case 1:
                            {
                              collectionGlobalNavigatorKey.currentState?.push(
                                  MaterialPageRoute(
                                      settings: RouteSettings(
                                          name: AppRouteNames
                                              .contactsHpaSearchScreen),
                                      builder: (context) {
                                        return ContactsHpaSearchScreen(
                                          contactsHpaSearchType:
                                              ContactsHpaSearchType
                                                  .contactNumber,
                                        );
                                      }));
                              break;
                            }
                          case 2:
                            {
                              collectionGlobalNavigatorKey.currentState?.push(
                                  MaterialPageRoute(
                                      settings: RouteSettings(
                                          name: AppRouteNames
                                              .contactsHpaSearchScreen),
                                      builder: (context) {
                                        return ContactsHpaSearchScreen(
                                          contactsHpaSearchType:
                                              ContactsHpaSearchType
                                                  .contactAddress,
                                        );
                                      }));
                              break;
                            }
                          case 3:
                            collectionGlobalNavigatorKey.currentState?.push(
                                MaterialPageRoute(
                                    settings: RouteSettings(
                                        name: AppRouteNames.raiseATicketScreen),
                                    builder: (context) {
                                      return RaiseATicketScreen();
                                    }));
                            break;
                        }
                      });
                },
              ),
            ],
          ),
          body: Column(
            children: [
              SearchWidgetComponent(
                key: ValueKey("k_HpaNumberWidget"),
                hint:
                    context.dispositionAndDepositionLocalization.selectHPAText,
                label: context.collectionCommonLocalization.hpaText,
                isOutLinedSearchBox: true,
                onClickSearchIcon: (value) {
                  context.read<HpaSearchBloc>().add(HpaNumberSearchEvent(
                      allocatedAccountsReqEntity:
                          AllocatedAccountsReqEntity(searchText: value),
                      navigationFrom: widget.navigationFrom));
                },
              ),
              BlocConsumer<HpaSearchBloc, HpaSearchDataState>(
                listener: (context, state) {
                  if (state.allocatedAccountEntity != null) {
                    if (widget.navigationFrom ==
                        NavigationFrom.paymentBottomTab) {
                      collectionGlobalNavigatorKey.currentState?.push(
                          MaterialPageRoute(
                              settings: RouteSettings(
                                  name: AppRouteNames.paymentScreen),
                              builder: (context) {
                                return PaymentScreen(
                                  allocatedAccountEntity:
                                      state.allocatedAccountEntity!,
                                  isSupervisor:
                                      state.userInfoEntity?.isSupervisor() ??
                                          false,
                                );
                              }));
                    } else if (widget.navigationFrom ==
                        NavigationFrom.ptpMomBottomTab) {
                      collectionGlobalNavigatorKey.currentState?.push(
                          MaterialPageRoute(
                              settings: RouteSettings(
                                  name: AppRouteNames.recordPtpScreen),
                              builder: (context) {
                                return RecordPtpPage(
                                  hpaNumber: state.allocatedAccountEntity
                                          ?.loanAccountNumber ??
                                      "",
                                  isAllocatedUser: state.allocatedAccountEntity
                                          ?.allocatedUser ??
                                      true,
                                );
                              }));
                    } else if (widget.navigationFrom ==
                        NavigationFrom.smePtpMomBottomTab) {
                      collectionGlobalNavigatorKey.currentState?.push(
                          MaterialPageRoute(
                              settings: RouteSettings(
                                  name: AppRouteNames.recordPtpScreen),
                              builder: (context) {
                                return SmeRecordPtpPage(
                                  hpaNumber: state.allocatedAccountEntity
                                          ?.loanAccountNumber ??
                                      "",
                                  isAllocatedUser: state.allocatedAccountEntity
                                          ?.allocatedUser ??
                                      true,
                                );
                              }));
                    }
                  } else if (state.showMessage != null) {
                    CommonUtils.showSnackBar(
                        state.showMessage.toString(), context);
                  }
                  if (state.hpaSearchListener ==
                      HpaSearchListener.lowBatteryLevelWarning) {
                    BatteryStatusDialogHelper.showLowBatteryDialog(
                        buildContext: context,
                        batteryLevelStatus: BatteryLevelStatus.warning);
                  } else if (state.hpaSearchListener ==
                      HpaSearchListener.lowBatteryLevelDanger) {
                    BatteryStatusDialogHelper.showLowBatteryDialog(
                        buildContext: context,
                        batteryLevelStatus: BatteryLevelStatus.danger);
                  }
                },
                builder: (context, state) {
                  if (state.noRecordFound == true) {
                    return Center(
                      key: ValueKey("k_NoRecordFound"),
                      child: NoDataFoundWidget(
                        noDataWidgetKey: const ValueKey("k_NoRecordFound"),
                        searchText: state.searchedHpaNumber,
                      ),
                    );
                  } else {
                    if (state.hpaSearchStatus == HpaSearchStatus.loading) {
                      return Expanded(
                        key: ValueKey("k_CircularLoader"),
                        child: Center(
                          child: ImageViewWidget(
                            asset: AppAsset.circular_loader,
                            height: Constants.kSize60,
                            width: Constants.kSize60,
                          ),
                        ),
                      );
                    } else {
                      return SizedBox();
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
