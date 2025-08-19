import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:visibility_detector/visibility_detector.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/constants/deposition_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../common/utils/battery_status_dialog_helper.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "../../../common/components/deposition_card_widget.dart";
import "../../../pis_details/data/model/pis_details_request_model.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../pis_details/presentation/ui/pis_details_screen.dart";
import "../../../rectify_pis/short_excess_amount/domain/enitities/rectify_pis_entity.dart";
import "../../../remove_receipt_error/presentation/ui/components/select_receipts_with_checkbox_widget.dart";
import "../../data/model/create_pay_in_slip_request_model.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import "../../domain/entities/unbatched_payment_entity.dart";
import "../bloc/deposition_bloc.dart";
import "components/confirm_button_widget.dart";
import "components/receipts_with_error_widget.dart";
import "unbatched_deposition_actions.dart";

class DepositionScreen extends StatelessWidget {
  DepositionScreen(
      {Key? key,
      UnbatchedDepositionActions? actions,
      this.pisDetailsBloc,
      this.isFromNotification = false})
      : super(key: key) {
    unbatchedDepositionActions = actions ?? UnbatchedDepositionActions();
  }

  late final UnbatchedDepositionActions? unbatchedDepositionActions;
  late final CreatePayInSlipEntity? createPayInSlipEntity;
  late final PISDetailsBloc? pisDetailsBloc;
  final bool isFromNotification;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DepositionBloc, DepositionDataState>(
        listener: (context, state) {
      if (state.depositionState == DepositionStatus.failure) {
        context.showSnackBarView(state.errorMessage ??
            context.collectionCommonLocalization.failureText);
      }
      if (state.depositionState == DepositionStatus.createPayInSlipSuccess) {
        if (state.createPayInSlipEntity?.status.toLowerCase() == kSuccess) {
          if (state.createPayInSlipEntity?.payInSlipNo?.isNotEmpty ?? false) {
            _showCreatePisSuccessDialog(context, state);
          } else {
            _showErrorDialog(context);
          }
        }
      } else if (state.depositionState == DepositionStatus.permissionCheck &&
          state.restriction != null &&
          state.restriction!.isNotEmpty) {
        List<RestrictionType> restriction = state.restriction!;
        UserRestrictionsDialogHelper.showPopUp(
            buildContext: context, restrictionType: restriction.first);
      }
      if (state.depositionListener ==
          DepositionListener.lowBatteryLevelWarning) {
        BatteryStatusDialogHelper.showLowBatteryDialog(
            buildContext: context,
            batteryLevelStatus: BatteryLevelStatus.warning);
      } else if (state.depositionListener ==
          DepositionListener.lowBatteryLevelDanger) {
        BatteryStatusDialogHelper.showLowBatteryDialog(
            buildContext: context,
            batteryLevelStatus: BatteryLevelStatus.danger);
      }

      if (state.depositionState == DepositionStatus.getPisDetailsSuccess) {
        _navigateToBankBranchDeposition(state.createdPisDetailsEntity);
      }

      if (state.depositionState == DepositionStatus.viewReceiptPDFSuccess) {
        unbatchedDepositionActions?.navigateToAttachmentViewerScreen(
            context: context, state: state);
      }
    }, builder: (context, state) {
      return Container(
        child: (state.rejectedPisDetailsEntity?.payInSlipNo != null &&
                state.navigateTo == DepositionNavigatePage.rejectedPisPage)
            ? BlocProvider(
                create: (context) => pisDetailsBloc ?? PISDetailsBloc()
                  ..add(
                    ShowRejectedPISDetailsEvent(state.rejectedPisDetailsEntity),
                  ),
                child: Stack(
                  children: [
                    PISDetailsScreen(showRectifyPage: true),
                    showLoaderWidget(
                        showLoader:
                            state.depositionState == DepositionStatus.initial)
                  ],
                ),
              )
            : UnBatchedDepositionScreen(
                unbatchedDepositionActions: unbatchedDepositionActions,
                isFromNotification: isFromNotification,
                hasReceiptError:
                    state.unBatchedPaymentEntity?.selectedFilterType ==
                        DepositionChipFilterType.receiptsWithError),
      );
    });
  }

  void _showErrorDialog(BuildContext context) {
    showDialog(
        context: collectionGlobalNavigatorKey.currentContext!,
        builder: (dialogContext) {
          return CustomDialogBoxWidget(
            key: UnBatchedDepositionWidgetKeys.errorDialogKey,
            title: context
                .dispositionAndDepositionLocalization.rejectedPISErrorTitle,
            primaryButtonTitle:
                context.dispositionAndDepositionLocalization.rectifyNow,
            image: AppAsset.document_failed,
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.pop(dialogContext);
            },
            onPrimaryButtonClick: () {
              Navigator.pop(dialogContext);
              context.read<DepositionBloc>().add(
                  GetDepositionUnBatchedPaymentsEvent(
                      depositionChipFilterType: DepositionChipFilterType.cash));
              context
                  .read<CollectionDashboardBloc>()
                  .add(TabChangeEvent(tabIndex: 3));
            },
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: context.dispositionAndDepositionLocalization
                      .rejectedPISErrorMessage,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
          );
        });
  }

  void _showCreatePisSuccessDialog(
      BuildContext context, DepositionDataState state) {
    bool isMultiplePis =
        (state.createPayInSlipEntity?.payInSlipNo?.length ?? 0) > 1;
    showDialog(
      context: collectionGlobalNavigatorKey.currentContext!,
      builder: (dialogContext) {
        return CustomDialogBoxWidget(
          key: UnBatchedDepositionWidgetKeys.dialogKey,
          image: AppAsset.document_success,
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.viewPayInSlipText,
          isColumnButton: true,
          isCloseButtonVisible: true,
          primaryButtonWidth: Constants.kSize160,
          onCloseButtonClick: () {
            Navigator.pop(dialogContext);
            context
                .read<DepositionBloc>()
                .add(GetDepositionUnBatchedPaymentsEvent());
          },
          onSecondaryButtonClick: () {
            Navigator.pop(dialogContext);
            context
                .read<DepositionBloc>()
                .add(GetDepositionUnBatchedPaymentsEvent());
            context.read<DepositionBloc>().add(
                  OnGoToSubmitPISEvent(
                    pisDetailsRequestModel: PISDetailsRequestModel(
                        payInSlipNo:
                            state.createPayInSlipEntity?.payInSlipNo?.first ??
                                ""),
                  ),
                );
          },
          onPrimaryButtonClick: () {
            Navigator.pop(dialogContext);
            context
                .read<DepositionBloc>()
                .add(GetDepositionUnBatchedPaymentsEvent());
            unbatchedDepositionActions?.onViewPISKebabMenuTap();
          },
          secondaryButtonTitle: isMultiplePis
              ? null
              : context
                  .dispositionAndDepositionLocalization.depositPayInSlipText,
          title: isMultiplePis
              ? context.dispositionAndDepositionLocalization
                  .twoPayInSlipsGeneratedSuccessfullyText
              : state.createPayInSlipEntity?.message ?? "",
        );
      },
      barrierDismissible: false,
    );
  }

  void _navigateToBankBranchDeposition(PISDetailsEntity? pisDetailsEntity) {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.bankBranchDepositionScreen),
        builder: (pageRouteContext) {
          return BankBranchDepositionScreen(
            bankBranchDepositionEntity: BankBranchDepositionEntity(
              payInSlipNo: pisDetailsEntity?.payInSlipNo ?? "",
              paymentMode: pisDetailsEntity?.paymentMode ?? "",
              totalNoOfReceipts:
                  pisDetailsEntity?.receiptDataEntity?.length ?? 0,
              payInSlipAmount: pisDetailsEntity?.totalAmount ?? 0.0,
              receiptDetails: pisDetailsEntity?.receiptDataEntity ?? [],
              isRectify: false,
              isCashCollectedOffline: pisDetailsEntity?.isCashCollectedOffline,
            ),
          );
        }));
  }
}

class UnBatchedDepositionScreen extends StatelessWidget {
  UnBatchedDepositionScreen(
      {Key? key,
      this.unbatchedDepositionActions,
      this.hasReceiptError,
      this.isFromNotification = false});

  UnBatchedPaymentTypeEntity? unBatchedPaymentListEntity;
  CreatePayInSlipEntity? createPayInSlipEntity;
  final UnbatchedDepositionActions? unbatchedDepositionActions;
  final bool isFromNotification;
  final bool? hasReceiptError;
  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key("unBatchedDepositionScreen-VD-key"),
      onVisibilityChanged: (VisibilityInfo info) {
        if (info.visibleFraction == 1) {
          context.read<DepositionBloc>().add(GetBatteryLevelDepositionEvent());
        }
      },
      child: Scaffold(
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Padding(
            padding: const EdgeInsets.only(left: Constants.kPadding16),
            child: Text(
              context.collectionCommonLocalization.depositionBottomBarText,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            hasReceiptError == false
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          elevation: 0,
                          side: BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(
                      
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                        ),
                        onPressed: () {
                          unbatchedDepositionActions
                              ?.onReportErrorKebabMenuTap(context);
                        },
                        child: Text(
                          kCancelReceipt,
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                              fontWeight: FontWeight.w500),
                        )),
                  )
                : SizedBox(),
            kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.dispositionAndDepositionLocalization
                      .reportErrorOnReceipt,
                  context
                      .dispositionAndDepositionLocalization.removeReportedError,
                  context
                      .dispositionAndDepositionLocalization.viewPayInSlipText,
                  context.dispositionAndDepositionLocalization
                      .cancelPayInSlipsText,
                  context.collectionCommonLocalization.helpdeskText,
                ],
                onItemSelected: (value) {
                  switch (value) {
                    case 0:
                      unbatchedDepositionActions
                          ?.onReportErrorKebabMenuTap(context);
                      break;
                    case 1:
                      unbatchedDepositionActions
                          ?.onRemoveErrReceiptsKebabMenuTap(context);

                      break;
                    case 2:
                      unbatchedDepositionActions?.onViewPISKebabMenuTap();
                      break;
                    case 3:
                      unbatchedDepositionActions
                          ?.onCancelPISKebabMenuTap(context);
                      break;
                    case 4:
                      unbatchedDepositionActions?.onHelpDeskKebabMenuTap();
                      break;
                  }
                })
          ],
          leadingIcon: (isFromNotification)
              ? IconButton(
                  icon: Icon(
                    FOSIcons.back_icon,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: "backButton",
                  ),
                  onPressed: () {
                    collectionGlobalNavigatorKey.currentState?.pop();
                  },
                )
              : null,
        ),
        body: BlocBuilder<DepositionBloc, DepositionDataState>(
          builder: (context, state) {
            if (state.depositionState == DepositionStatus.unBatchedSuccess ||
                state.depositionState == DepositionStatus.initial ||
                state.depositionState ==
                    DepositionStatus.createPayInSlipFailure ||
                state.depositionState ==
                    DepositionStatus.createPayInSlipSuccess ||
                state.depositionState == DepositionStatus.rectifyPisSuccess ||
                state.depositionState == DepositionStatus.permissionCheck) {
              DepositionChipFilterType selectedFilter =
                  DepositionChipFilterType.cash;
              bool isRectifyPis = false;
              List<ReceiptDataEntity> receiptsList = [];
              double totalAmountSelectedReceipts = 0.0;

              if (state.depositionState != DepositionStatus.rectifyPisSuccess) {
                selectedFilter =
                    state.unBatchedPaymentEntity?.selectedFilterType ??
                        DepositionChipFilterType.cash;
                unBatchedPaymentListEntity = state.unBatchedPaymentEntity
                    ?.getUnBatchedPaymentTypeEntityByType(selectedFilter);
                receiptsList = [
                  ...unBatchedPaymentListEntity?.paymentTypeList
                          ?.where((element) => !(element.hasError ?? true))
                          .toList() ??
                      []
                ];
              } else {
                isRectifyPis = true;
                for (ReceiptDataEntity element
                    in state.selectedReceiptsToRectify ?? []) {
                  totalAmountSelectedReceipts = totalAmountSelectedReceipts +
                      (element.receiptAmount ?? 0);
                }
              }

              return Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: isRectifyPis
                            ? EdgeInsets.only(
                                left: Constants.kPadding8,
                                top: Constants.kPadding16,
                              )
                            : EdgeInsets.symmetric(
                                vertical: Constants.kPadding16,
                                horizontal: Constants.kPadding8),
                        child: ApplicationChipWidget<DepositionChipFilterType>(
                          title: "",
                          isMandatory: false,
                          spacing: Constants.kPadding8,
                          options: DepositionChipFilterType.values,
                          chipLabelBuilder: (DepositionChipFilterType option) {
                            return isRectifyPis
                                ? _getRejectedPisFilterName(
                                    option,
                                    context,
                                    state.rectifyPisEntity
                                            ?.totalCashReceiptsToRectify ??
                                        0)
                                : _getFilterName(option, context,
                                    state.unBatchedPaymentEntity);
                          },
                          chipSuperScriptBuilder:
                              (DepositionChipFilterType option) => null,
                          defaultSelection: selectedFilter,
                          onChipSelection: (DepositionChipFilterType? val) {
                            if (state.depositionState !=
                                DepositionStatus.rectifyPisSuccess) {
                              context.read<DepositionBloc>().add(
                                    OnTapDepositionChipFilterTypeEvent(
                                        depositionChipFilterType: val ??
                                            DepositionChipFilterType.cash),
                                  );
                            }
                          },
                          isScrollToMaxExtent: selectedFilter ==
                              DepositionChipFilterType.receiptsWithError,
                        ),
                      ),
                      selectedFilter ==
                              DepositionChipFilterType.receiptsWithError
                          ? (unBatchedPaymentListEntity
                                      ?.receiptsWithError?.keys.isNotEmpty ??
                                  false)
                              ? Expanded(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                          child: ReceiptsWithErrorWidget(
                                        unBatchedPaymentListEntity:
                                            unBatchedPaymentListEntity,
                                        onViewReceiptClick: (itemEntity) async {
                                          BlocProvider.of<DepositionBloc>(
                                                  context)
                                              .add(
                                                  OnViewDepositionReceiptPDFClickEvent(
                                                      receiptDataEntity:
                                                          itemEntity));
                                        },
                                      )),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: context
                                              .getColor(AppColor.primary_white),
                                          borderRadius: BorderRadius.circular(
                                              Constants.kSize10),
                                          boxShadow: [
                                            BoxShadow(
                                              color: context
                                                  .getColor(AppColor
                                                      .primary_background_grey)
                                                  .withOpacity(0.13),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                              offset: Offset(0, 0),
                                            ),
                                          ],
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(
                                              Constants.kSize16),
                                          child: FilledButtonWidget(
                                            onButtonPress: () {
                                              unbatchedDepositionActions
                                                  ?.onRemoveErrReceiptsKebabMenuTap(
                                                      context);
                                            },
                                            title: kRemoveCancelledReceipts,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              : Center(child: NoDataFoundWidget())
                          : _isReceiptsNotEmpty(receiptsList,
                                  rectifyPisEntity: state.rectifyPisEntity,
                                  isRectifyPis: isRectifyPis)
                              ? Expanded(
                                  child: Column(
                                    children: [
                                      isRectifyPis
                                          ? Expanded(
                                              flex: 8,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    right:
                                                        Constants.kPadding16),
                                                child: ListView(
                                                  children: [
                                                    if (state
                                                            .rectifyPisEntity
                                                            ?.currentPisReceiptsEntity
                                                            .isNotEmpty ??
                                                        false)
                                                      SelectReceiptsWithCheckBoxWidget(
                                                        key: UnBatchedDepositionWidgetKeys
                                                            .currentReceiptsView,
                                                        onTapSelected:
                                                            (selectedValue,
                                                                index) {
                                                          context
                                                              .read<
                                                                  DepositionBloc>()
                                                              .add(
                                                                SelectManuallyReceiptsEvent(
                                                                    selectedValue:
                                                                        selectedValue,
                                                                    index:
                                                                        index,
                                                                    rectifyReceiptType:
                                                                        RectifyReceiptType
                                                                            .currentReceipt),
                                                              );
                                                        },
                                                        label:
                                                            "${context.dispositionAndDepositionLocalization.currentReceipts} (${state.rectifyPisEntity?.currentPisReceiptsEntity.length})",
                                                        receiptsData: state
                                                                .rectifyPisEntity
                                                                ?.currentPisReceiptsEntity ??
                                                            [],
                                                        onViewReceiptClick:
                                                            (itemEntity) async {
                                                          BlocProvider.of<
                                                                      DepositionBloc>(
                                                                  context)
                                                              .add(OnViewDepositionReceiptPDFClickEvent(
                                                                  receiptDataEntity:
                                                                      itemEntity));
                                                        },
                                                      ),
                                                    if (state
                                                            .rectifyPisEntity
                                                            ?.pisDetailsEntityList
                                                            ?.isNotEmpty ??
                                                        false)
                                                      ListView.builder(
                                                          physics:
                                                              NeverScrollableScrollPhysics(),
                                                          shrinkWrap: true,
                                                          itemCount: state
                                                              .rectifyPisEntity
                                                              ?.pisDetailsEntityList
                                                              ?.length,
                                                          itemBuilder:
                                                              (context, index) {
                                                            PISDetailsEntity
                                                                rejectedPis =
                                                                state.rectifyPisEntity!
                                                                        .pisDetailsEntityList![
                                                                    index];
                                                            return SelectReceiptsWithCheckBoxWidget(
                                                              key: UnBatchedDepositionWidgetKeys
                                                                  .rejectedReceiptsView,
                                                              onTapSelected:
                                                                  (selectedValue,
                                                                      idx) {
                                                                context
                                                                    .read<
                                                                        DepositionBloc>()
                                                                    .add(
                                                                      SelectManuallyReceiptsEvent(
                                                                          selectedValue:
                                                                              selectedValue,
                                                                          index:
                                                                              idx,
                                                                          rectifyReceiptType: RectifyReceiptType
                                                                              .rejectedReceipt,
                                                                          rejectedReceiptIndex:
                                                                              index),
                                                                    );
                                                              },
                                                              label:
                                                                  "${context.dispositionAndDepositionLocalization.rejectedReceiptsTitlePrefix} ${rejectedPis.payInSlipNo}: ${rejectedPis.reason} (${rejectedPis.receiptDataEntity?.length})",
                                                              receiptsData:
                                                                  rejectedPis
                                                                          .receiptDataEntity ??
                                                                      [],
                                                              onViewReceiptClick:
                                                                  (itemEntity) async {
                                                                BlocProvider.of<
                                                                            DepositionBloc>(
                                                                        context)
                                                                    .add(OnViewDepositionReceiptPDFClickEvent(
                                                                        receiptDataEntity:
                                                                            itemEntity));
                                                              },
                                                            );
                                                          }),
                                                    if (state
                                                            .rectifyPisEntity
                                                            ?.unBatchedPaymentEntity
                                                            ?.cashListDetails
                                                            ?.paymentTypeList
                                                            ?.isNotEmpty ??
                                                        false)
                                                      SelectReceiptsWithCheckBoxWidget(
                                                        key: UnBatchedDepositionWidgetKeys
                                                            .unBatchedReceiptsView,
                                                        onTapSelected:
                                                            (selectedValue,
                                                                index) {
                                                          context
                                                              .read<
                                                                  DepositionBloc>()
                                                              .add(
                                                                SelectManuallyReceiptsEvent(
                                                                    selectedValue:
                                                                        selectedValue,
                                                                    index:
                                                                        index,
                                                                    rectifyReceiptType:
                                                                        RectifyReceiptType
                                                                            .unBatchedReceipt),
                                                              );
                                                        },
                                                        label:
                                                            "${context.dispositionAndDepositionLocalization.unatchedReceipts} (${state.rectifyPisEntity?.unBatchedPaymentEntity?.cashListDetails?.paymentTypeList?.length})",
                                                        receiptsData: state
                                                                .rectifyPisEntity
                                                                ?.unBatchedPaymentEntity
                                                                ?.cashListDetails
                                                                ?.paymentTypeList ??
                                                            [],
                                                        onViewReceiptClick:
                                                            (itemEntity) async {
                                                          BlocProvider.of<
                                                                      DepositionBloc>(
                                                                  context)
                                                              .add(OnViewDepositionReceiptPDFClickEvent(
                                                                  receiptDataEntity:
                                                                      itemEntity));
                                                        },
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            )

                                          //Normal deposition widget
                                          : Expanded(
                                              flex: 8,
                                              child: ListView.builder(
                                                itemCount: receiptsList.length,
                                                itemBuilder: (context, index) {
                                                  return Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                            left: Constants
                                                                .kPadding16,
                                                            right: Constants
                                                                .kPadding16,
                                                            bottom: Constants
                                                                .kPadding16),
                                                    child: DepositionCardWidget(
                                                      receiptDataEntity:
                                                          receiptsList[index],
                                                      onViewReceiptClick:
                                                          (itemEntity) async {
                                                        BlocProvider.of<
                                                                    DepositionBloc>(
                                                                context)
                                                            .add(OnViewDepositionReceiptPDFClickEvent(
                                                                receiptDataEntity:
                                                                    itemEntity));
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                      if (!isRectifyPis ||
                                          (state.selectedReceiptsToRectify
                                                  ?.isNotEmpty ??
                                              false))
                                        Flexible(
                                          child: ConfirmButtonWidget(
                                            totalReceipts: isRectifyPis
                                                ? state
                                                    .selectedReceiptsToRectify
                                                    ?.length
                                                : unBatchedPaymentListEntity
                                                    ?.totalReceipts,
                                            totalReceiptsAmount: isRectifyPis
                                                ? totalAmountSelectedReceipts
                                                : unBatchedPaymentListEntity
                                                    ?.totalAmount,
                                            onConfirmClick: () {
                                              if (isRectifyPis) {
                                                unbatchedDepositionActions
                                                    ?.navigateToBankBranchDeposition(
                                                        context,
                                                        state: state,
                                                        totalAmountSelectedReceipts:
                                                            totalAmountSelectedReceipts);
                                              } else {
                                                if (state.isButtonEnable ==
                                                    true) {
                                                  _onConfirmClick(receiptsList,
                                                      selectedFilter, context);
                                                }
                                              }
                                            },
                                          ),
                                        )
                                    ],
                                  ),
                                )
                              : state.depositionState ==
                                          DepositionStatus.unBatchedSuccess ||
                                      state.depositionState ==
                                          DepositionStatus.rectifyPisSuccess
                                  ? Center(child: NoDataFoundWidget())
                                  : IgnorePointer()
                    ],
                  ),
                  showLoaderWidget(
                      showLoader:
                          state.depositionState == DepositionStatus.initial),
                ],
              );
            } else if (state.depositionState == DepositionStatus.failure) {
              return Center(
                child: Text(
                  context.collectionCommonLocalization.failureText,
                  style: TextStyle(
                      color: context.getColor(
                        AppColor.primary_disabled_grey,
                      ),
                      fontSize: Constants.kSize16),
                ),
              );
            } else {
              return IgnorePointer();
            }
          },
        ),
      ),
    );
  }

  void _onConfirmClick(List<ReceiptDataEntity> receiptsList,
      DepositionChipFilterType selectedFilter, BuildContext context) {
    List<PaymentCollections> paymentCollectionsList = [];
    receiptsList
        .map((e) => paymentCollectionsList.add(PaymentCollections(
            hpaNO: e.hpaNo ?? "",
            receiptNo: e.receiptNo ?? "",
            receiptAmount: e.receiptAmount ?? 0.0,
            branch: e.branch,
            customerName: e.customerName ?? "",
            receiptDate: e.receiptDate ?? "",
            accountType: e.accountType ?? "")))
        .toList();

    CreatePayInSlipRequestModel createPayInSlipRequest =
        CreatePayInSlipRequestModel(
      paymentMode: selectedFilter == DepositionChipFilterType.cashOffline
          ? kCash.toUpperCase()
          : selectedFilter.name.toUpperCase(),
      paymentCollections: paymentCollectionsList,
      isCashCollectedOffline:
          selectedFilter == DepositionChipFilterType.cashOffline,
    );

    BlocProvider.of<DepositionBloc>(context).add(
        ConfirmDepositionUnBatchedPaymentsEvent(
            createPayInSlipRequestModel: createPayInSlipRequest));
  }

  String _getFilterName(DepositionChipFilterType option, BuildContext context,
      UnBatchedPaymentEntity? unBatchedPaymentEntity) {
    switch (option) {
      case DepositionChipFilterType.receiptsWithError:
        return "${context.dispositionAndDepositionLocalization.receiptsWithErrorText} ${(unBatchedPaymentEntity?.receiptsWithErrorDetails?.totalReceipts ?? 0) == 0 ? "" : "(${unBatchedPaymentEntity?.receiptsWithErrorDetails?.totalReceipts})"}";
      case DepositionChipFilterType.cash:
        return "${context.dispositionAndDepositionLocalization.cashOnline} ${(unBatchedPaymentEntity?.cashListDetails?.totalReceipts ?? 0) == 0 ? "" : "(${unBatchedPaymentEntity?.cashListDetails?.totalReceipts})"}";
      case DepositionChipFilterType.cashOffline:
        return "${context.dispositionAndDepositionLocalization.cashOffline} ${(unBatchedPaymentEntity?.cashOfflineListDetails?.totalReceipts ?? 0) == 0 ? "" : "(${unBatchedPaymentEntity?.cashOfflineListDetails?.totalReceipts})"}";
      case DepositionChipFilterType.dD:
        return "${context.dispositionAndDepositionLocalization.ddText} ${((unBatchedPaymentEntity?.dDListDetails?.totalReceipts ?? 0) == 0) ? "" : "(${unBatchedPaymentEntity?.dDListDetails?.totalReceipts})"}";
      case DepositionChipFilterType.cheque:
        return "${context.dispositionAndDepositionLocalization.chequeText} ${(unBatchedPaymentEntity?.chequeListDetails?.totalReceipts ?? 0) == 0 ? "" : "(${unBatchedPaymentEntity?.chequeListDetails?.totalReceipts})"}";
    }
  }

  String _getRejectedPisFilterName(DepositionChipFilterType option,
      BuildContext context, int totalCashReceipts) {
    switch (option) {
      case DepositionChipFilterType.receiptsWithError:
        return "${context.dispositionAndDepositionLocalization.receiptsWithErrorText}";
      case DepositionChipFilterType.cash:
        return "${context.dispositionAndDepositionLocalization.cashOnline} ($totalCashReceipts)";
      case DepositionChipFilterType.cashOffline:
        return "${context.dispositionAndDepositionLocalization.cashOffline}";
      case DepositionChipFilterType.dD:
        return "${context.dispositionAndDepositionLocalization.ddText}";
      case DepositionChipFilterType.cheque:
        return "${context.dispositionAndDepositionLocalization.chequeText}";
    }
  }

  bool _isReceiptsNotEmpty(List<ReceiptDataEntity>? receiptsList,
      {bool isRectifyPis = false, RectifyPisEntity? rectifyPisEntity}) {
    if (isRectifyPis) {
      return (rectifyPisEntity?.currentPisReceiptsEntity.isNotEmpty ?? false) ||
          (rectifyPisEntity
                  ?.unBatchedPaymentEntity?.cashListDetails?.totalReceipts !=
              null) ||
          (rectifyPisEntity?.pisDetailsEntityList?.isNotEmpty ?? false);
    }

    return unBatchedPaymentListEntity != null &&
        unBatchedPaymentListEntity?.totalReceipts != null &&
        unBatchedPaymentListEntity?.totalAmount != null &&
        (receiptsList != null && receiptsList.isNotEmpty);
  }
}

Widget showLoaderWidget({required bool showLoader}) {
  if (showLoader) {
    return Container(
      padding: const EdgeInsets.only(bottom: kToolbarHeight),
      key: ValueKey("k_showLoader_ImageViewWidget"),
      color: Colors.transparent,
      child: Center(
        child: CustomLoadingIndicator(),
      ),
    );
  }
  return IgnorePointer();
}
