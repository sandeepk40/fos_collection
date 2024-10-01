import "package:dls/assets/app_asset.dart";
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
import "../../../../../core/constants/deposition_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../view_pay_in_slip/presentation/ui/components/view_pay_in_slip_card_widget.dart";
import "../bloc/cancel_pis_bloc.dart";
import "cancel_pay_in_slip_actions.dart";

class CancelPayInSlipScreen extends StatelessWidget {
  final CancelPayInSlipActions? cancelPayInSlipActions;

  CancelPayInSlipScreen({
    Key? key,
    CancelPayInSlipActions? actions,
  })  : cancelPayInSlipActions = actions ?? CancelPayInSlipActions(),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ViewPayInSlipWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.dispositionAndDepositionLocalization.cancelPayInSlipsText,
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
                cancelPayInSlipActions?.onHelpDeskKebabMenuTap();
              })
        ],
        leadingIcon: IconButton(
          key: CancelPayInSlipWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel:
                context.collectionCommonLocalization.backButtonLabelText,
          ),
          onPressed: () {
            cancelPayInSlipActions?.onBackButtonTap();
          },
        ),
      ),
      body: BlocConsumer<CancelPISBloc, CancelPISDataState>(
        listener: (context, state) {
          if (state.cancelPisStateStatus == CancelPISStateStatus.failure ||
              state.cancelPisStateStatus ==
                  CancelPISStateStatus.cancelPayInSlipFailure) {
            context.showSnackBarView(state.errorMessage ??
                context.collectionCommonLocalization.failureText);
          } else if (state.cancelPisStateStatus ==
              CancelPISStateStatus.cancelPayInSlipSuccess) {
            context.showSnackBarView(state.cancelPISEntity?.message ?? "");
            cancelPayInSlipActions?.onBackButtonTap(reloadPage: true);
          }
        },
        builder: (context, state) {
          if (_showView(state)) {
            return Stack(
              children: [
                (state.payInSlips?.isNotEmpty ?? false)
                    ? Padding(
                        padding: const EdgeInsets.only(
                            left: Constants.kPadding8,
                            top: Constants.kPadding8,
                            right: Constants.kPadding20),
                        child: Column(
                          children: [
                            Row(children: [
                              Checkbox(
                                key:
                                    CancelPayInSlipWidgetKeys.selectAllCheckbox,
                                value: state.isSelectAll,
                                activeColor:
                                    context.getColor(AppColor.secondary_blue),
                                onChanged: (selectedValue) {
                                  context.read<CancelPISBloc>().add(
                                      SelectAllPISEvent(
                                          selectAllValue: selectedValue));
                                },
                              ),
                              Text(
                                context.dispositionAndDepositionLocalization
                                    .selectAllText,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ]),
                            Expanded(
                              child: ListView.builder(
                                key: ViewPayInSlipWidgetKeys.listview,
                                itemCount: state.payInSlips?.length,
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Checkbox(
                                        value:
                                            state.payInSlips![index].isSelected,
                                        activeColor: context
                                            .getColor(AppColor.secondary_blue),
                                        onChanged: (selectedValue) {
                                          context.read<CancelPISBloc>().add(
                                              SelectManuallyPISEvent(
                                                  selectedValue: selectedValue,
                                                  index: index));
                                        },
                                      ),
                                      Expanded(
                                        child: ViewPayInSlipCardWidget(
                                          viewPayInSlipEntity:
                                              state.payInSlips![index],
                                          showHorizontalMargin: false,
                                          onTapCard: () {
                                            cancelPayInSlipActions
                                                ?.onPayInSlipCardTap(
                                                    state.payInSlips![index]);
                                          },
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: Constants.kPadding12,
                                  bottom: Constants.kPadding20),
                              child: FilledButtonWidget(
                                onButtonPress:
                                    (state.enableCancelPisButton ?? false)
                                        ? () {
                                            _showConfirmationDialog(context);
                                          }
                                        : null,
                                title: context
                                    .dispositionAndDepositionLocalization
                                    .cancelPayInSlipText,
                              ),
                            ),
                          ],
                        ),
                      )
                    : (state.cancelPisStateStatus ==
                            CancelPISStateStatus.pisListSuccess)
                        ? Padding(
                            padding:
                                const EdgeInsets.only(bottom: kToolbarHeight),
                            child: NoDataFoundWidget(),
                          )
                        : SizedBox.shrink(),
                if (state.cancelPisStateStatus == CancelPISStateStatus.initial)
                  _ShowLoaderWidget()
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

  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CustomDialogBoxWidget(
          key: UnBatchedDepositionWidgetKeys.dialogKey,
          image: AppAsset.lead_delete,
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.yesCancel,
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.pop(dialogContext);
          },
          onPrimaryButtonClick: () {
            Navigator.pop(dialogContext);
            context.read<CancelPISBloc>().add(CancelPISButtonClickEvent());
          },
          title: context
              .dispositionAndDepositionLocalization.cancelPisConfirmationText,
        );
      },
      barrierDismissible: false,
    );
  }

  bool _showView(CancelPISDataState state) {
    return state.cancelPisStateStatus == CancelPISStateStatus.pisListSuccess ||
        state.cancelPisStateStatus ==
            CancelPISStateStatus.cancelPayInSlipFailure ||
        state.cancelPisStateStatus ==
            CancelPISStateStatus.cancelPayInSlipSuccess ||
        state.cancelPisStateStatus == CancelPISStateStatus.initial;
  }
}

class _ShowLoaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Constants.kSize60),
      child: CustomLoadingIndicator(
        key: CancelPayInSlipWidgetKeys.loadingIndicator,
      ),
    );
  }
}
