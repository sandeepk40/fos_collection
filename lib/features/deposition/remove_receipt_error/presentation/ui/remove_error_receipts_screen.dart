import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/constants/deposition_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../data/model/update_receipt_status_request_model.dart";
import "../bloc/remove_error_receipts_bloc.dart";
import "components/select_receipts_with_checkbox_widget.dart";
import "remove_error_receipts_actions.dart";

class RemoveErrorReceiptsScreen extends StatelessWidget {
  final RemoveErrorReceiptsActions? removeErrorReceiptsActions;

  RemoveErrorReceiptsScreen({
    Key? key,
    RemoveErrorReceiptsActions? actions,
  })  : removeErrorReceiptsActions = actions ?? RemoveErrorReceiptsActions(),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ViewPayInSlipWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.dispositionAndDepositionLocalization.removeReportedError,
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
                removeErrorReceiptsActions?.onHelpDeskKebabMenuTap();
              })
        ],
        leadingIcon: IconButton(
          key: RemoveErrReceiptsWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel:
                context.collectionCommonLocalization.backButtonLabelText,
          ),
          onPressed: () {
            removeErrorReceiptsActions?.onBackButtonTap();
          },
        ),
      ),
      body: BlocConsumer<RemoveErrorReceiptsBloc, RemoveErrorReceiptsState>(
        listener: (context, state) {
          if (state.removeErrorReceiptsStatus ==
                  RemoveErrorReceiptsStatus.failure ||
              state.removeErrorReceiptsStatus ==
                  RemoveErrorReceiptsStatus.updateReceiptStatusFailure) {
            context.showSnackBarView(state.errorMessage ??
                context.collectionCommonLocalization.failureText);
          } else if (state.removeErrorReceiptsStatus ==
              RemoveErrorReceiptsStatus.updateReceiptStatusSuccess) {
            removeErrorReceiptsActions?.onBackButtonTap(reloadPage: true);
          } else if (state.removeErrorReceiptsStatus ==
              RemoveErrorReceiptsStatus.viewReceiptPDFSuccess) {
            removeErrorReceiptsActions?.navigateToAttachmentViewerScreen(
                context: context, state: state);
          }
        },
        builder: (context, state) {
          if (_showView(state)) {
            return Stack(
              children: [
                _isErrorReceiptsNotEmpty(state)
                    ? Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: Constants.kPadding8,
                                  top: Constants.kPadding8,
                                  right: Constants.kPadding20),
                              child: ListView(
                                children: [
                                  Row(children: [
                                    Checkbox(
                                      key: RemoveErrReceiptsWidgetKeys
                                          .selectAllCheckbox,
                                      value: state.isSelectAll,
                                      activeColor: context
                                          .getColor(AppColor.secondary_blue),
                                      onChanged: (selectedValue) {
                                        context
                                            .read<RemoveErrorReceiptsBloc>()
                                            .add(SelectAllErrReceiptsEvent(
                                                selectAllValue: selectedValue));
                                      },
                                    ),
                                    Text(
                                      context
                                          .dispositionAndDepositionLocalization
                                          .selectAllText,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ]),
                                  SelectReceiptsWithCheckBoxWidget(
                                    key: RemoveErrReceiptsWidgetKeys
                                        .cashListview,
                                    onTapSelected: (selectedValue, index) {
                                      context
                                          .read<RemoveErrorReceiptsBloc>()
                                          .add(
                                            SelectManuallyErrReceiptsEvent(
                                                selectedValue: selectedValue,
                                                index: index,
                                                paymentMode: kCash),
                                          );
                                    },
                                    label:
                                        "${context.dispositionAndDepositionLocalization.cashText} ${context.dispositionAndDepositionLocalization.receiptsText.toLowerCase()}",
                                    receiptsData: state.errorReceiptsEntity
                                            ?.cashErrReceipts ??
                                        [],
                                    onViewReceiptClick: (itemEntity) async {
                                      BlocProvider.of<RemoveErrorReceiptsBloc>(
                                              context)
                                          .add(OnViewReceiptPDFClickEvent(
                                        receiptDataEntity: itemEntity,
                                      ));
                                    },
                                  ),
                                  SelectReceiptsWithCheckBoxWidget(
                                    key: RemoveErrReceiptsWidgetKeys
                                        .chequeListview,
                                    onTapSelected: (selectedValue, index) {
                                      context
                                          .read<RemoveErrorReceiptsBloc>()
                                          .add(SelectManuallyErrReceiptsEvent(
                                              selectedValue: selectedValue,
                                              index: index,
                                              paymentMode: kCheque));
                                    },
                                    label:
                                        "${context.dispositionAndDepositionLocalization.chequeText} ${context.dispositionAndDepositionLocalization.receiptsText.toLowerCase()}",
                                    receiptsData: state.errorReceiptsEntity
                                            ?.chequeErrReceipts ??
                                        [],
                                    onViewReceiptClick: (itemEntity) async {
                                      BlocProvider.of<RemoveErrorReceiptsBloc>(
                                              context)
                                          .add(OnViewReceiptPDFClickEvent(
                                        receiptDataEntity: itemEntity,
                                      ));
                                    },
                                  ),
                                  SelectReceiptsWithCheckBoxWidget(
                                    key: RemoveErrReceiptsWidgetKeys.ddListview,
                                    onTapSelected: (selectedValue, index) {
                                      context
                                          .read<RemoveErrorReceiptsBloc>()
                                          .add(
                                            SelectManuallyErrReceiptsEvent(
                                                selectedValue: selectedValue,
                                                index: index,
                                                paymentMode: kDD),
                                          );
                                    },
                                    label:
                                        "${context.dispositionAndDepositionLocalization.ddText} ${context.dispositionAndDepositionLocalization.receiptsText.toLowerCase()}",
                                    receiptsData: state.errorReceiptsEntity
                                            ?.ddErrReceipts ??
                                        [],
                                    onViewReceiptClick: (itemEntity) async {
                                      BlocProvider.of<RemoveErrorReceiptsBloc>(
                                              context)
                                          .add(OnViewReceiptPDFClickEvent(
                                        receiptDataEntity: itemEntity,
                                      ));
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (state.enableRemoveErrReceiptButton ?? false)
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
                                    spreadRadius: Constants.kSize2,
                                    blurRadius: Constants.kSize5,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(Constants.kSize16),
                                child: FilledButtonWidget(
                                  onButtonPress: () {
                                    //Update status of receipts
                                    List<String> receiptsIds = [];
                                    for (var element
                                        in state.selectedReceipts) {
                                      receiptsIds.add(element.receiptNo ?? "");
                                    }
                                    context.read<RemoveErrorReceiptsBloc>().add(
                                          UpdateReceiptStatusEvent(
                                              updateReceiptStatusRequestModel:
                                                  UpdateReceiptStatusRequestModel(
                                                      receiptIds: receiptsIds)),
                                        );
                                  },
                                  title:
                                      "${context.dispositionAndDepositionLocalization.removeReportedErrButtonPrefix} ${state.selectedReceipts.length} ${context.dispositionAndDepositionLocalization.receiptsText.toLowerCase()}",
                                ),
                              ),
                            )
                        ],
                      )
                    : (state.removeErrorReceiptsStatus ==
                            RemoveErrorReceiptsStatus.errReceiptsSuccess)
                        ? Padding(
                            padding:
                                const EdgeInsets.only(bottom: kToolbarHeight),
                            child: NoDataFoundWidget(),
                          )
                        : SizedBox.shrink(),
                if (state.removeErrorReceiptsStatus ==
                    RemoveErrorReceiptsStatus.initial)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Constants.kSize60),
                    child: CustomLoadingIndicator(
                      key: CancelPayInSlipWidgetKeys.loadingIndicator,
                    ),
                  ),
                showLoaderWidget(
                    showLoader: state.removeErrorReceiptsStatus ==
                        RemoveErrorReceiptsStatus.viewReceiptPDFLoading)
              ],
            );
          } else {
            return Padding(
              padding: const EdgeInsets.only(bottom: kToolbarHeight),
              child: NoDataFoundWidget(),
            );
          }
        },
      ),
    );
  }

  bool _showView(RemoveErrorReceiptsState state) {
    return state.removeErrorReceiptsStatus ==
            RemoveErrorReceiptsStatus.errReceiptsSuccess ||
        state.removeErrorReceiptsStatus ==
            RemoveErrorReceiptsStatus.updateReceiptStatusFailure ||
        state.removeErrorReceiptsStatus ==
            RemoveErrorReceiptsStatus.updateReceiptStatusSuccess ||
        state.removeErrorReceiptsStatus == RemoveErrorReceiptsStatus.initial ||
        state.removeErrorReceiptsStatus ==
            RemoveErrorReceiptsStatus.viewReceiptPDFSuccess ||
        state.removeErrorReceiptsStatus ==
            RemoveErrorReceiptsStatus.viewReceiptPDFLoading;
  }

  bool _isErrorReceiptsNotEmpty(RemoveErrorReceiptsState state) {
    return (state.errorReceiptsEntity?.cashErrReceipts?.isNotEmpty ?? false) ||
        (state.errorReceiptsEntity?.ddErrReceipts?.isNotEmpty ?? false) ||
        (state.errorReceiptsEntity?.chequeErrReceipts?.isNotEmpty ?? false);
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
