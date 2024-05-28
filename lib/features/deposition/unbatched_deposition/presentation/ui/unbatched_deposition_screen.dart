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
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/constants/deposition_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../common/utils/battery_status_dialog_helper.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "../../../common/components/deposition_card_widget.dart";
import "../../../pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../pis_details/presentation/ui/pis_details_screen.dart";
import "../../data/model/create_pay_in_slip_request_model.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import "../../domain/entities/unbatched_payment_entity.dart";
import "../bloc/deposition_bloc.dart";
import "components/receipts_with_error_widget.dart";
import "unbatched_deposition_actions.dart";

class DepositionScreen extends StatelessWidget {
  DepositionScreen({Key? key, UnbatchedDepositionActions? actions})
      : super(key: key) {
    unbatchedDepositionActions = actions ?? UnbatchedDepositionActions();
  }

  late final UnbatchedDepositionActions? unbatchedDepositionActions;
  late final CreatePayInSlipEntity? createPayInSlipEntity;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DepositionBloc, DepositionDataState>(
        listener: (context, state) {
      if (state.depositionState == DepositionStatus.failure ||
          state.depositionState == DepositionStatus.createPayInSlipFailure) {
        context.showSnackBarView(state.errorMessage ??
            context.collectionCommonLocalization.failureText);
      }
      if (state.depositionState == DepositionStatus.createPayInSlipSuccess) {
        createPayInSlipEntity = state.createPayInSlipEntity;
        if (state.createPayInSlipEntity?.status.toLowerCase() == kSuccess) {
          _showCreatePisSuccessDialog(context, state);
        }
      } else if (state.depositionState == DepositionStatus.permissionCheck &&
          state.restriction != null &&
          state.restriction!.isNotEmpty) {
        List<RestrictionType> restriction = state.restriction!;
        UserRestrictionsDialogHelper.showPopUp(
            buildContext: context, restrictionType: restriction.first);
      }
    }, builder: (context, state) {
      return Container(
        child: (state.rejectedPisDetailsEntity?.payInSlipNo != null)
            ? BlocProvider(
                create: (context) => PISDetailsBloc()
                  ..add(
                    ShowRejectedPISDetailsEvent(state.rejectedPisDetailsEntity),
                  ),
                child: PISDetailsScreen(showRectifyPage: true),
              )
            : UnBatchedDepositionScreen(
                unbatchedDepositionActions: unbatchedDepositionActions,
                isRectify: state.isRectify,
              ),
      );
    });
  }

  void _showCreatePisSuccessDialog(
      BuildContext context, DepositionDataState state) {
    bool isMultiplePis = (createPayInSlipEntity?.payInSlipNo?.length ?? 0) > 1;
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
            _navigateToBankBranchDeposition(state);
          },
          onPrimaryButtonClick: () {
            Navigator.pop(dialogContext);
            context
                .read<DepositionBloc>()
                .add(GetDepositionUnBatchedPaymentsEvent());
            unbatchedDepositionActions?.viewPISButtonClick(context);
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

  void _navigateToBankBranchDeposition(DepositionDataState state) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (pageRouteContext) {
      final selectedFilterType =
          state.unBatchedPaymentEntity?.selectedFilterType ??
              DepositionChipFilterType.cash;
      final unBatchedPaymentEntity = state.unBatchedPaymentEntity
          ?.getUnBatchedPaymentTypeEntityByType(selectedFilterType);

      return BankBranchDepositionScreen(
        bankBranchDepositionEntity: BankBranchDepositionEntity(
          payInSlipNo: state.createPayInSlipEntity?.payInSlipNo?.first ?? "",
          paymentMode: selectedFilterType.name.toUpperCase(),
          totalNoOfReceipts: unBatchedPaymentEntity?.totalReceipts ?? 0,
          payInSlipAmount: unBatchedPaymentEntity?.totalAmount ?? 0.0,
          receiptDetails: unBatchedPaymentEntity?.paymentTypeList ?? [],
          isRectify: false,
        ),
      );
    }));
  }
}

class UnBatchedDepositionScreen extends StatelessWidget {
  UnBatchedDepositionScreen(
      {Key? key, this.unbatchedDepositionActions, this.isRectify});

  UnBatchedPaymentTypeEntity? unBatchedPaymentListEntity;
  CreatePayInSlipEntity? createPayInSlipEntity;
  final UnbatchedDepositionActions? unbatchedDepositionActions;
  final bool? isRectify;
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
          leadingIcon: (isRectify ?? false)
              ? IconButton(
                  icon: Icon(
                    FOSIcons.back_icon,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: "backButton",
                  ),
                  onPressed: () {
                    unbatchedDepositionActions?.onBackButtonTap();
                  },
                )
              : null,
        ),
        body: BlocConsumer<DepositionBloc, DepositionDataState>(
          listener: (context, state) {
            if (state.depositionState == DepositionStatus.failure) {
              context.showSnackBarView(state.errorMessage ??
                  context.collectionCommonLocalization.failureText);
            }
            if (state.depositionState ==
                DepositionStatus.createPayInSlipSuccess) {
              createPayInSlipEntity = state.createPayInSlipEntity;
              if (createPayInSlipEntity?.status.toLowerCase() == kSuccess) {
                _showCreatePisSuccessDialog(context, state);
              }
            } else if (state.depositionState ==
                    DepositionStatus.permissionCheck &&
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
          },
          builder: (context, state) {
            if (state.depositionState == DepositionStatus.unBatchedSuccess ||
                state.depositionState == DepositionStatus.initial ||
                state.depositionState ==
                    DepositionStatus.createPayInSlipFailure ||
                state.depositionState ==
                    DepositionStatus.createPayInSlipSuccess) {
              DepositionChipFilterType selectedFilter =
                  state.unBatchedPaymentEntity?.selectedFilterType ??
                      DepositionChipFilterType.cash;
              unBatchedPaymentListEntity = state.unBatchedPaymentEntity
                  ?.getUnBatchedPaymentTypeEntityByType(selectedFilter);
              List<ReceiptDataEntity>? receiptsList = [
                ...unBatchedPaymentListEntity?.paymentTypeList
                        ?.where((element) => !(element.hasError ?? true))
                        .toList() ??
                    []
              ];
              return Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: Constants.kPadding16,
                            horizontal: Constants.kPadding8),
                        child: ApplicationChipWidget<DepositionChipFilterType>(
                          title: "",
                          isMandatory: false,
                          spacing: Constants.kPadding8,
                          options: DepositionChipFilterType.values,
                          chipLabelBuilder: (DepositionChipFilterType option) {
                            return _getFilterName(option, context);
                          },
                          chipSuperScriptBuilder:
                              (DepositionChipFilterType option) => null,
                          defaultSelection: selectedFilter,
                          onChipSelection: (DepositionChipFilterType? val) {
                            if (!state.isRectify) {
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
                                  child: ReceiptsWithErrorWidget(
                                      unBatchedPaymentListEntity:
                                          unBatchedPaymentListEntity),
                                )
                              : Center(child: NoDataFoundWidget())
                          : _isUnBatchedPaymentListValid(receiptsList)
                              ? Expanded(
                                  child: Column(
                                    children: [
                                      Expanded(
                                        flex: 8,
                                        child: ListView.builder(
                                          itemCount: receiptsList.length,
                                          itemBuilder: (context, index) {
                                            return Container(
                                              margin: const EdgeInsets.only(
                                                  left: Constants.kPadding16,
                                                  right: Constants.kPadding16,
                                                  bottom: Constants.kPadding16),
                                              child: DepositionCardWidget(
                                                  receiptDataEntity:
                                                      receiptsList[index]),
                                            );
                                          },
                                        ),
                                      ),
                                      Flexible(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: Constants.kPadding16),
                                          decoration: BoxDecoration(
                                            color: context.getColor(
                                                AppColor.secondary_light_blue2),
                                            borderRadius: BorderRadius.circular(
                                                Constants.kSize10),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.13),
                                                spreadRadius: 2,
                                                blurRadius: 5,
                                                offset: Offset(0, 0),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      "${CommonUtils.formatAmountWithCommas(unBatchedPaymentListEntity?.totalAmount ?? 0.0)}",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displayLarge!
                                                          .copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700),
                                                    ),
                                                  ),
                                                  Text(
                                                    "${context.dispositionAndDepositionLocalization.totalReceiptsText} (${unBatchedPaymentListEntity?.totalReceipts})",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                                ],
                                              ),
                                              FilledButtonWidget(
                                                title: context
                                                    .dispositionAndDepositionLocalization
                                                    .confirmText,
                                                width: Constants.kSize150,
                                                onButtonPress: () {
                                                  _onConfirmClick(receiptsList,
                                                      selectedFilter, context);
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              : state.depositionState ==
                                      DepositionStatus.unBatchedSuccess
                                  ? Center(child: NoDataFoundWidget())
                                  : IgnorePointer()
                    ],
                  ),
                  if (state.depositionState == DepositionStatus.initial)
                    Container(
                      padding: const EdgeInsets.only(bottom: kToolbarHeight),
                      key: ValueKey("k_showLoader_ImageViewWidget"),
                      color: Colors.transparent,
                      child: Center(
                        child: CustomLoadingIndicator(),
                      ),
                    )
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

  String _getFilterName(DepositionChipFilterType option, BuildContext context) {
    switch (option) {
      case DepositionChipFilterType.cash:
        return context.dispositionAndDepositionLocalization.cashOnline;
      case DepositionChipFilterType.cashOffline:
        return context.dispositionAndDepositionLocalization.cashOffline;
      case DepositionChipFilterType.dD:
        return context.dispositionAndDepositionLocalization.ddText;
      case DepositionChipFilterType.cheque:
        return context.dispositionAndDepositionLocalization.chequeText;
      case DepositionChipFilterType.receiptsWithError:
        return context
            .dispositionAndDepositionLocalization.receiptsWithErrorText;
    }
  }

  void _showCreatePisSuccessDialog(
      BuildContext context, DepositionDataState state) {
    bool isMultiplePis = (createPayInSlipEntity?.payInSlipNo?.length ?? 0) > 1;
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
            _navigateToBankBranchDeposition(state: state, context: context);
          },
          onPrimaryButtonClick: () {
            Navigator.pop(dialogContext);
            context
                .read<DepositionBloc>()
                .add(GetDepositionUnBatchedPaymentsEvent());
            unbatchedDepositionActions?.viewPISButtonClick(context);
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

  void _navigateToBankBranchDeposition(
      {required DepositionDataState state, required BuildContext context}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (pageRouteContext) {
      final selectedFilterType =
          state.unBatchedPaymentEntity?.selectedFilterType ??
              DepositionChipFilterType.cash;
      final unBatchedPaymentEntity = state.unBatchedPaymentEntity
          ?.getUnBatchedPaymentTypeEntityByType(selectedFilterType);

      final bankBranchDepositionEntity = BankBranchDepositionEntity(
        payInSlipNo:
            (state.createPayInSlipEntity?.payInSlipNo?.isNotEmpty ?? false)
                ? state.createPayInSlipEntity!.payInSlipNo!.first
                : "",
        paymentMode: selectedFilterType == DepositionChipFilterType.cashOffline
            ? DepositionChipFilterType.cash.name.toUpperCase()
            : selectedFilterType.name.toUpperCase(),
        totalNoOfReceipts: unBatchedPaymentEntity?.totalReceipts ?? 0,
        payInSlipAmount: unBatchedPaymentEntity?.totalAmount ?? 0.0,
        receiptDetails: unBatchedPaymentEntity?.paymentTypeList ?? [],
        isRectify: false,
        isCashCollectedOffline:
            selectedFilterType == DepositionChipFilterType.cashOffline,
      );
      return BankBranchDepositionScreen(
        bankBranchDepositionEntity: bankBranchDepositionEntity,
      );
    }));
  }

  bool _isUnBatchedPaymentListValid(List<ReceiptDataEntity>? receiptsList) {
    return unBatchedPaymentListEntity != null &&
        unBatchedPaymentListEntity?.totalReceipts != null &&
        unBatchedPaymentListEntity?.totalAmount != null &&
        (receiptsList != null && receiptsList.isNotEmpty);
  }
}
