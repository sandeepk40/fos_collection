import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/deposition_widget_keys.dart";
import "../../../remove_receipt_error/presentation/ui/components/select_receipts_with_checkbox_widget.dart";
import "report_error_on_receipt_actions.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../common/components/deposition_card_widget.dart";
import "../bloc/report_error_on_receipt_bloc.dart";

class ReportErrorOnReceiptScreen extends StatelessWidget {
  final ReportErrOnReceiptActions? reportErrOnReceiptActions;

  ReportErrorOnReceiptScreen({Key? key, ReportErrOnReceiptActions? actions})
      : reportErrOnReceiptActions = actions ?? ReportErrOnReceiptActions(),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.dispositionAndDepositionLocalization.reportErrorOnReceipt,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [
                context.collectionCommonLocalization.helpdeskText,
              ],
              onItemSelected: (value) {
                switch (value) {
                  case 0:
                    reportErrOnReceiptActions?.onHelpDeskKebabMenuTap();
                    break;
                }
              })
        ],
        leadingIcon: IconButton(
          key: ReportErrOnReceiptWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            reportErrOnReceiptActions?.onBackButtonTap();
          },
        ),
      ),
      body: BlocConsumer<ReportErrorOnReceiptBloc, ReportErrorOnReceiptState>(
        listener: (context, state) {
          if (state.reportErrorOnReceiptState ==
              ReportErrorOnReceiptStatus.failure) {
            context.showSnackBarView(state.errorMessage ??
                context.collectionCommonLocalization.failureText);
          }
          if (state.reportErrorOnReceiptState ==
              ReportErrorOnReceiptStatus.reportErrSuccess) {
            collectionGlobalNavigatorKey.currentState?.pop(true);
          }

          if (state.reportErrorOnReceiptState ==
              ReportErrorOnReceiptStatus.viewReceiptPDFSuccess) {
            reportErrOnReceiptActions?.navigateToAttachmentViewerScreen(
                context: context, state: state);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              state.reportErrorOnReceiptState ==
                      ReportErrorOnReceiptStatus.initial
                  ? Container(
                      padding: const EdgeInsets.only(bottom: kToolbarHeight),
                      key: ReportErrOnReceiptWidgetKeys.showLoader,
                      color: Colors.transparent,
                      child: Center(
                        child: CustomLoadingIndicator(),
                      ),
                    )
                  : Stack(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            _showView(state) && _isReceiptsNotEmpty(state)
                                ? Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: Constants.kPadding8,
                                          top: Constants.kPadding8,
                                          right: Constants.kPadding20),
                                      child: ListView(
                                        children: [
                                          if (state.receiptDataEntity?.receiptNo
                                                  ?.isNotEmpty ??
                                              false)
                                            SelectReceiptsWithCheckBoxWidget(
                                              key: ReportErrOnReceiptWidgetKeys
                                                  .recentReceiptView,
                                              onTapSelected:
                                                  (selectedValue, index) {
                                                context
                                                    .read<
                                                        ReportErrorOnReceiptBloc>()
                                                    .add(
                                                      SelectManuallyReceiptsEvent(
                                                          selectedValue:
                                                              selectedValue,
                                                          index: index,
                                                          isRecentReceipt:
                                                              true),
                                                    );
                                              },
                                              label:
                                                  "${context.dispositionAndDepositionLocalization.mostRecentReceipt}",
                                              receiptsData: [
                                                state.receiptDataEntity!
                                              ],
                                              isTag: true,
                                              tagType: TagType.paymentMode,
                                              onViewReceiptClick:
                                                  (itemEntity) async {
                                                BlocProvider.of<
                                                            ReportErrorOnReceiptBloc>(
                                                        context)
                                                    .add(
                                                        OnViewReceiptPDFClickEvent(
                                                  receiptDataEntity: itemEntity,
                                                ));
                                              },
                                            ),
                                          SelectReceiptsWithCheckBoxWidget(
                                            key: ReportErrOnReceiptWidgetKeys
                                                .rejectedReceiptsView,
                                            onTapSelected:
                                                (selectedValue, index) {
                                              context
                                                  .read<
                                                      ReportErrorOnReceiptBloc>()
                                                  .add(
                                                    SelectManuallyReceiptsEvent(
                                                      selectedValue:
                                                          selectedValue,
                                                      index: index,
                                                    ),
                                                  );
                                            },
                                            label:
                                                "${context.dispositionAndDepositionLocalization.rejectedCashReceipts}(${state.rejectedReceipts?.length})",
                                            receiptsData:
                                                state.rejectedReceipts ?? [],
                                            onViewReceiptClick:
                                                (itemEntity) async {
                                              BlocProvider.of<
                                                          ReportErrorOnReceiptBloc>(
                                                      context)
                                                  .add(
                                                      OnViewReceiptPDFClickEvent(
                                                receiptDataEntity: itemEntity,
                                              ));
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : Expanded(
                                    child: NoDataFoundWidget(),
                                  ),
                            Padding(
                              padding: const EdgeInsets.all(Constants.kSize16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    FOSIcons.info_blue,
                                    color: context
                                        .getColor(AppColor.secondary_blue),
                                  ),
                                  SizedBox(
                                    width: Constants.kSize8,
                                  ),
                                  Expanded(
                                    child: Text(
                                      context
                                          .dispositionAndDepositionLocalization
                                          .infoMsgForErrorOnReceipt,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: context.getColor(AppColor
                                                .primary_prefilled_grey),
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: context.getColor(AppColor.primary_white),
                                borderRadius:
                                    BorderRadius.circular(Constants.kSize10),
                                boxShadow: [
                                  BoxShadow(
                                    color: context
                                        .getColor(
                                            AppColor.primary_background_grey)
                                        .withOpacity(0.13),
                                    spreadRadius: 2,
                                    blurRadius: 5,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(Constants.kSize16),
                                child: FilledButtonWidget(
                                  onButtonPress: (state
                                                  .reportErrorOnReceiptState ==
                                              ReportErrorOnReceiptStatus
                                                  .success &&
                                          (state.enableReportErrReceiptButton ??
                                              false))
                                      ? () {
                                          List<String> receiptsIds = [];
                                          for (var element
                                              in state.selectedReceipts) {
                                            receiptsIds
                                                .add(element.receiptNo ?? "");
                                          }
                                          BlocProvider.of<
                                                      ReportErrorOnReceiptBloc>(
                                                  context)
                                              .add(
                                            ReportErrorReceiptEvent(
                                                receiptNos: receiptsIds),
                                          );
                                        }
                                      : null,
                                  title: context
                                      .dispositionAndDepositionLocalization
                                      .reportErrorOnReceipt,
                                ),
                              ),
                            )
                          ],
                        ),
                        showLoaderWidget(
                            showLoader: state.reportErrorOnReceiptState ==
                                ReportErrorOnReceiptStatus
                                    .viewReceiptPDFLoading)
                      ],
                    ),
            ],
          );
        },
      ),
    );
  }

  bool _isReceiptsNotEmpty(ReportErrorOnReceiptState state) {
    return (state.receiptDataEntity?.receiptNo?.isNotEmpty ?? false) ||
        (state.rejectedReceipts?.isNotEmpty ?? false);
  }

  bool _showView(ReportErrorOnReceiptState state) {
    return state.reportErrorOnReceiptState ==
            ReportErrorOnReceiptStatus.success ||
        state.reportErrorOnReceiptState == ReportErrorOnReceiptStatus.failure ||
        state.reportErrorOnReceiptState ==
            ReportErrorOnReceiptStatus.reportErrSuccess ||
        state.reportErrorOnReceiptState ==
            ReportErrorOnReceiptStatus.viewReceiptPDFSuccess ||
        state.reportErrorOnReceiptState ==
            ReportErrorOnReceiptStatus.viewReceiptPDFLoading;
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
}
