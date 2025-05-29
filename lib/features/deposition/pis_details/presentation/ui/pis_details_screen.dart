import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_ack_pis_entity.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "../../../common/components/deposition_card_widget.dart";
import "../../../rectify_pis/update_bank_unclear_ack/presentation/ui/components/update_bank_unclear_ack_widget.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../../view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "../bloc/pis_details_bloc.dart";
import "../bloc/pis_details_state.dart";
import "pis_details_actions.dart";

class PISDetailsScreen extends StatelessWidget {
  final ViewPayInSlipEntity? viewPayInSlipEntity;
  final bool isRejectedPIS;
  final bool showRectifyPage;
  final bool isFromNotification;
  final PISDetailsActions? pisDetailsActions;

  PISDetailsScreen(
      {super.key,
      this.viewPayInSlipEntity,
      this.isRejectedPIS = false,
      this.showRectifyPage = false,
      PISDetailsActions? actions,
      this.isFromNotification = false})
      : pisDetailsActions = actions ?? PISDetailsActions(),
        super();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_pay_in_slip_details"),
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Padding(
          padding: EdgeInsets.only(
              left: (showRectifyPage)
                  ? Constants.kPadding16
                  : Constants.kPadding0),
          child: Text(
            context.dispositionAndDepositionLocalization.payInSlipDetailText,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: showRectifyPage
            ? <Widget>[
                kebabMenuButton(
                    key: GlobalKey(),
                    popList: [
                      context.dispositionAndDepositionLocalization
                          .reportErrorOnReceipt,
                      context.dispositionAndDepositionLocalization
                          .removeReportedError,
                      context.dispositionAndDepositionLocalization
                          .viewPayInSlipText,
                      context.dispositionAndDepositionLocalization
                          .cancelPayInSlipsText,
                      context.collectionCommonLocalization.helpdeskText,
                    ],
                    onItemSelected: (value) {
                      switch (value) {
                        case 0:
                          pisDetailsActions?.onReportErrorKebabMenuTap(context);
                          break;

                        case 1:
                          pisDetailsActions
                              ?.onRemoveErrReceiptsKebabMenuTap(context);
                          break;
                        case 2:
                          pisDetailsActions?.onViewPISKebabMenuTap();
                          break;
                        case 3:
                          pisDetailsActions?.onCancelPISKebabMenuTap(context);
                          break;
                        case 4:
                          pisDetailsActions?.onHelpDeskKebabMenuTap();
                          break;
                      }
                    })
              ]
            : null,
        leadingIcon: (showRectifyPage)
            ? null
            : IconButton(
                icon: Icon(
                  FOSIcons.back_icon,
                  size: Constants.kSize16,
                  color: context.getColor(AppColor.primary_dark_grey),
                  semanticLabel: "backButton",
                ),
                onPressed: () {
                  pisDetailsActions?.onBackButtonTap();
                },
              ),
      ),
      body: BlocConsumer<PISDetailsBloc, PISDetailsState>(
        listener: (context, state) {
          if (state.pisDetailsState == PISDetailsStatus.failure) {
            context.showSnackBarView(state.errorMessage ??
                context.collectionCommonLocalization.failureText);
          }
          if (state.pisDetailsState == PISDetailsStatus.rectifyPis) {
            pisDetailsActions?.navigateToDepositionScreen(
                context: context,
                state: state,
                isFromNotification: isFromNotification);
          }
          if (state.pisDetailsState == PISDetailsStatus.viewReceiptPDFSuccess) {
            pisDetailsActions?.navigateToAttachmentViewerScreen(
                context: context, state: state);
          }
        },
        builder: (context, state) {
          if ((state.pisDetailsState == PISDetailsStatus.success ||
                  state.pisDetailsState ==
                      PISDetailsStatus.viewReceiptPDFSuccess) &&
              isFromNotification &&
              state.pisDetailsEntity?.status?.toLowerCase() !=
                  kRejected.toLowerCase()) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    context.getAsset(AppAsset.no_data_found_img),
                    package: "dls",
                  ),
                  Text(
                    "${context.dispositionAndDepositionLocalization.pisAlreadyRectifiedText}",
                    style: AppFonts.georamaRegular16,
                  ),
                ],
              ),
            );
          } else if (state.pisDetailsState == PISDetailsStatus.success ||
              state.pisDetailsState == PISDetailsStatus.rectifyPis ||
              state.pisDetailsState == PISDetailsStatus.viewReceiptPDFSuccess) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(Constants.kSize16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: context.getColor(AppColor.primary_white),
                      borderRadius: BorderRadius.circular(Constants.kSize10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.13),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(Constants.kSize16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "#${state.pisDetailsEntity?.payInSlipNo}",
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(color: AppColors.primaryShadowBlack),
                        ),
                        const SizedBox(height: Constants.kSize4),
                        Row(
                          children: [
                            Text(
                                "${context.dispositionAndDepositionLocalization.statusText}: ",
                                style: Theme.of(context).textTheme.titleSmall),
                            Text(
                              "${state.pisDetailsEntity?.status?.capitalizeWithLowercase()}",
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium
                                  ?.copyWith(
                                    color: CommonUtils.getViewPayInSlipType(state
                                                .pisDetailsEntity?.status
                                                ?.capitalizeWithLowercase() ??
                                            "")
                                        .color,
                                  ),
                            ),
                            Spacer(),
                            Text(
                                "${DateTimeHelper.changeDateFormat(state.pisDetailsEntity?.pisCreationDate)}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 10)),
                          ],
                        ),
                        const SizedBox(height: Constants.kSize4),
                        Row(
                          children: [
                            Text(
                                "${context.dispositionAndDepositionLocalization.totalAmountText}: ",
                                style: Theme.of(context).textTheme.titleSmall),
                            Text(
                                "${CommonUtils.formatAmountWithCommas(state.pisDetailsEntity?.totalAmount ?? 0)}",
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                        const SizedBox(height: Constants.kSize4),
                        Row(
                          children: [
                            Text(
                                "${context.collectionCommonLocalization.modeText}: ",
                                style: Theme.of(context).textTheme.titleSmall),
                            Text(
                                "${_getPaymentModeText(context: context, modeText: state.pisDetailsEntity?.paymentMode ?? "")}",
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Divider(
                              thickness: 1, color: AppColors.primaryLightGrey1),
                        ),
                        if (state.pisDetailsEntity?.status?.toLowerCase() !=
                            ViewPayInSlipType.created.name.toLowerCase()) ...[
                          Text(
                            context.dispositionAndDepositionLocalization
                                .placeOfDepositText,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          const SizedBox(height: Constants.kSize4),
                          Text(
                            "${state.pisDetailsEntity?.placeOfDeposit?.toLowerCase() == kBank.toLowerCase() ? context.dispositionAndDepositionLocalization.bankText : context.dispositionAndDepositionLocalization.mmfslBranchText}: ${(state.pisDetailsEntity?.listAckPisEntity?.isNotEmpty ?? false) ? state.pisDetailsEntity?.bankDetailEntity?.branchName : state.pisDetailsEntity?.branchName}",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          if (state.pisDetailsEntity?.placeOfDeposit
                                  ?.toLowerCase() ==
                              kBank.toLowerCase()) ...[
                            const SizedBox(height: Constants.kSize20),
                            ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: state.pisDetailsEntity
                                          ?.listAckPisEntity?.isEmpty ??
                                      false
                                  ? 0
                                  : state.pisDetailsEntity?.listAckPisEntity
                                      ?.length,
                              itemBuilder: (context, index) {
                                return ackSlip(
                                    context,
                                    state.pisDetailsEntity
                                        ?.listAckPisEntity?[index]);
                              },
                            ),
                          ],
                          if (state.pisDetailsEntity?.status?.toLowerCase() ==
                              ViewPayInSlipType.rejected.name) ...[
                            Text(
                              context.dispositionAndDepositionLocalization
                                  .reasonText,
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            const SizedBox(height: Constants.kSize4),
                            Text(
                              "${viewPayInSlipEntity?.reason ?? state.pisDetailsEntity?.reason ?? ""}",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: Constants.kSize8),
                            child: Divider(
                                thickness: 1,
                                color: AppColors.primaryLightGrey1),
                          ),
                        ],
                        Text(
                          "${context.dispositionAndDepositionLocalization.receiptsText} (${state.pisDetailsEntity?.receiptDataEntity?.length})",
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: Constants.kSize20),
                        ListView.separated(
                          itemCount: state.pisDetailsEntity?.receiptDataEntity
                                  ?.length ??
                              0,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, int index) {
                            return DepositionCardWidget(
                              receiptDataEntity: state
                                  .pisDetailsEntity?.receiptDataEntity?[index],
                              tagType: TagType.status,
                              isTag: (state.pisDetailsEntity?.status
                                          ?.toLowerCase() ==
                                      kPending.toLowerCase()) ||
                                  (state.pisDetailsEntity?.status
                                          ?.toLowerCase() ==
                                      kCompleted.toLowerCase()),
                              tagColor: state.pisDetailsEntity
                                          ?.receiptDataEntity?[index].status
                                          ?.toLowerCase() ==
                                      kPending.toLowerCase()
                                  ? context.getColor(
                                      AppColor.primary_red_background1)
                                  : context.getColor(
                                      AppColor.secondary_light_green1),
                              onViewReceiptClick:
                                  (ReceiptDataEntity? receiptDataEntity) {
                                BlocProvider.of<PISDetailsBloc>(context).add(
                                    OnViewReceiptPDFClickEvent(
                                        receiptDataEntity));
                              },
                            );
                          },
                          separatorBuilder: (context, int index) {
                            return const SizedBox(height: Constants.kSize20);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: Constants.kSize16,
                  ),
                  if (state.pisDetailsEntity?.status?.toLowerCase() ==
                      ViewPayInSlipType.created.name.toLowerCase())
                    FilledButtonWidget(
                      title: context.dispositionAndDepositionLocalization
                          .depositPayInSlipText,
                      width: Constants.kSize150,
                      onButtonPress: () {
                        if (isRejectedPIS) {
                          _showErrorDialog(context);
                        } else {
                          pisDetailsActions?.onDepositPayInSlipTap(
                              context, state);
                        }
                      },
                    )
                  else if ((showRectifyPage ||
                          (isFromNotification &&
                              state.pisDetailsEntity?.noOfRejectedPIS == 1)) &&
                      state.pisDetailsEntity?.status?.toLowerCase() ==
                          ViewPayInSlipType.rejected.name.toLowerCase())
                    FilledButtonWidget(
                      title:
                          context.dispositionAndDepositionLocalization.rectify,
                      width: Constants.kSize150,
                      onButtonPress: () {
                        switch (state.pisDetailsEntity?.reasonType) {
                          case kUnclearAck:
                            _showUpdateBankUnclearAckWidget(
                                pisDetailScreenContext: context,
                                mainContext:
                                    collectionGlobalNavigatorKey.currentContext,
                                state: state);
                            break;
                          case kShortAmountSubmitted:
                          case kExcessAmountSubmitted:
                            BlocProvider.of<PISDetailsBloc>(context).add(
                                OnRectifyClickEvent(state.pisDetailsEntity));
                            break;
                        }
                      },
                    ),
                  isFromNotification &&
                          (state.pisDetailsEntity?.noOfRejectedPIS ?? 0) > 1
                      ? InkWell(
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                                text:
                                    "${context.dispositionAndDepositionLocalization.multiplePisExist} ",
                                style: AppFonts.georamaMedium14,
                                children: [
                                  TextSpan(
                                      text: context
                                          .dispositionAndDepositionLocalization
                                          .rectifyLinkText,
                                      style: TextStyle(color: Colors.lightBlue))
                                ]),
                          ),
                          onTap: () {
                            collectionGlobalNavigatorKey.currentState
                                ?.popUntil((route) => route.isFirst);
                            if (homeNavigatorKey.currentContext != null) {
                              homeNavigatorKey.currentContext
                                  ?.read<CollectionDashboardBloc>()
                                  .add(TabChangeEvent(tabIndex: 3));
                            }
                          })
                      : IgnorePointer()
                ],
              ),
            );
          } else if (state.pisDetailsState == PISDetailsStatus.initial) {
            return CustomLoadingIndicator();
          } else {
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
          }
        },
      ),
    );
  }

  String _getPaymentModeText(
      {required BuildContext context, required String modeText}) {
    if (modeText.toLowerCase() == kDD.toLowerCase()) {
      return context.dispositionAndDepositionLocalization.ddText;
    } else if (modeText.toLowerCase() == kCash.toLowerCase()) {
      return context.dispositionAndDepositionLocalization.cashText;
    } else if (modeText.toLowerCase() == kCheque.toLowerCase()) {
      return context.dispositionAndDepositionLocalization.chequeText;
    }
    return "";
  }

  void _showErrorDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return CustomDialogBoxWidget(
            title: context
                .dispositionAndDepositionLocalization.rejectedPISErrorTitle,
            primaryButtonTitle:
                context.dispositionAndDepositionLocalization.rectifyNow,
            image: AppAsset.document_failed,
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.pop(context);
            },
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              collectionGlobalNavigatorKey.currentState
                  ?.popUntil((route) => route.isFirst);
              if (dispositionNavigatorKey.currentContext != null) {
                dispositionNavigatorKey.currentContext
                    ?.read<CollectionDashboardBloc>()
                    .add(TabChangeEvent(tabIndex: 3));
              }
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

  void _showUpdateBankUnclearAckWidget(
      {required BuildContext? mainContext,
      required BuildContext pisDetailScreenContext,
      required PISDetailsState state}) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize10),
            topRight: Radius.circular(Constants.kSize10)),
      ),
      isScrollControlled: true,
      context: mainContext ?? pisDetailScreenContext,
      builder: (updateBankUnclearAckContext) {
        return UpdateBankUnclearAckWidget(
          onSuccessSubmitPIS: (title) {
            Navigator.pop(updateBankUnclearAckContext);
            _showSuccessDialog(title, pisDetailScreenContext);
          },
          onFailureSubmitPIS: (failureText) {
            Navigator.pop(updateBankUnclearAckContext);
            pisDetailScreenContext.showSnackBarView(failureText);
          },
          bankBranchDepositionEntity: BankBranchDepositionEntity(
            payInSlipNo: state.pisDetailsEntity?.payInSlipNo ?? "",
            paymentMode: state.pisDetailsEntity?.paymentMode ?? "",
            totalNoOfReceipts:
                state.pisDetailsEntity?.receiptDataEntity?.length ?? 0,
            payInSlipAmount: state.pisDetailsEntity?.totalAmount ?? 0.0,
            placeOfDepositType: PlaceOfDepositType.bank,
            receiptDetails: state.pisDetailsEntity?.receiptDataEntity ?? [],
            listAckPisEntity: state.pisDetailsEntity?.listAckPisEntity
                    ?.map(
                      (e) => AckPisEntity(
                          acknowledgementSlipName: e.acknowledgementSlipName,
                          acknowledgementSlip: e.acknowledgementSlip,
                          ackIndex: e.ackIndex),
                    )
                    .toList() ??
                [],
            selectedBankDetailEntity: MappedBankDetailEntity(
                branchName:
                    state.pisDetailsEntity?.bankDetailEntity?.branchName,
                tcCode: state.pisDetailsEntity?.bankDetailEntity?.tcCode,
                branchKey: state.pisDetailsEntity?.bankDetailEntity?.branchKey),
            isRectify: true,
            reasonType: state.pisDetailsEntity?.reasonType,
            reason: state.pisDetailsEntity?.reason,
          ),
        );
      },
    );
  }

  Widget ackSlip(BuildContext context, AckPisEntity? ackPisEntity) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: context.getColor(AppColor.primary_white),
            borderRadius: BorderRadius.circular(Constants.kSize10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.13),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 0),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: Constants.kSize10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: Constants.kSize10, right: Constants.kSize6),
                child: Row(children: [
                  RichText(
                    text: TextSpan(
                      text: context.dispositionAndDepositionLocalization
                          .acknowledgementSlipText,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      children: <TextSpan>[
                        TextSpan(
                          text: kStar,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color:
                                    context.getColor(AppColor.dark_error_red),
                              ),
                        ),
                      ],
                    ),
                  ),
                ]),
              ),
              SizedBox(height: Constants.kSize8),
              Container(
                width: double.infinity,
                height: Constants.kSize128,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Constants.kSize4),
                  child:
                      (ackPisEntity?.acknowledgementSlip?.isNotEmpty ?? false)
                          ? Image.memory(
                              CommonUtils.convertBase64ToImage(
                                  ackPisEntity?.acknowledgementSlip ?? ""),
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              context.getAsset(AppAsset.no_data_found_img),
                              package: "dls",
                            ),
                ),
              ),
              const SizedBox(height: Constants.kSize15),
              if (ackPisEntity?.acknowledgementSlipName?.isNotEmpty ?? false)
                Padding(
                  padding: const EdgeInsets.only(left: Constants.kSize12),
                  child: Text("${ackPisEntity?.acknowledgementSlipName}.png",
                      style: Theme.of(context).textTheme.bodySmall),
                ),
            ],
          ),
        ),
        SizedBox(height: Constants.kSize20)
      ],
    );
  }

  void _showSuccessDialog(String title, BuildContext pisDetailScreenContext) {
    showDialog(
      context: collectionGlobalNavigatorKey.currentContext!,
      builder: (context) {
        return CustomDialogBoxWidget(
          image: AppAsset.document_success,
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.okText,
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            pisDetailsActions?.onCloseOrOkayButtonTap(
                context, pisDetailScreenContext);
          },
          onPrimaryButtonClick: () {
            pisDetailsActions?.onCloseOrOkayButtonTap(
                context, pisDetailScreenContext);
          },
          title: title,
        );
      },
    );
  }
}
