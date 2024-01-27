import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/ui/view_pay_in_slip_actions.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../common/components/chip_filter_list_widget.dart";
import "../../../pis_details/data/model/pis_details_request_model.dart";
import "../../../pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../pis_details/presentation/ui/pis_details_screen.dart";
import "../bloc/view_pay_in_slip_bloc.dart";
import "components/view_pay_in_slip_card_widget.dart";

class ViewPayInSlipScreen extends StatelessWidget {
  ViewPayInSlipType? selectedFilter;
  ViewPayInSlipActions? viewPayInSlipActions;

  ViewPayInSlipScreen({
    Key? key,
    ViewPayInSlipActions? actions,
  }) : super(key: key) {
    viewPayInSlipActions = actions ?? ViewPayInSlipActions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ViewPayInSlipWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.dispositionAndDepositionLocalization.allPayInSlipsText,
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
                viewPayInSlipActions?.onHelpDeskKebabMenuTap();
              })
        ],
        leadingIcon: IconButton(
          key: BankBranchDepositionWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            viewPayInSlipActions?.onBackButtonTap();
          },
        ),
      ),
      body: BlocConsumer<ViewPayInSlipBloc, ViewPayInSlipState>(
        listener: (context, state) {
          if (state is ViewPayInSlipFailedState) {
            context.showSnackBarView(
              state.errorMessage,
            );
          }
        },
        builder: (context, state) {
          if (state is ViewPayInSlipInitialState) {
            return CustomLoadingIndicator(
              key: ViewPayInSlipWidgetKeys.loadingIndicator,
            );
          } else if (state is ViewPayInSlipLoadedState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: Constants.kPadding20,
                      left: Constants.kPadding10,
                      bottom: Constants.kPadding10),
                  child: ApplicationChipWidget<ViewPayInSlipType>(
                    title: "Chips",
                    isMandatory: false,
                    spacing: Constants.kPadding8,
                    options: ViewPayInSlipType.values,
                    chipLabelBuilder: (ViewPayInSlipType option) {
                      final count = state.pisTypeCount[option];
                      return "${option.text.capitalize()}${count == 0 ? "" : " ($count)"}";
                    },
                    chipSuperScriptBuilder: (ViewPayInSlipType option) => null,
                    defaultSelection: selectedFilter ?? ViewPayInSlipType.all,
                    onChipSelection: (ViewPayInSlipType? val) {
                      selectedFilter = val;
                      BlocProvider.of<ViewPayInSlipBloc>(context).add(
                        OnTapFliterViewPaySlipTypeEvent(
                            val ?? ViewPayInSlipType.all),
                      );
                    },
                  ),
                ),
                if (state.viewPayInSlips.isNotEmpty)
                  Expanded(
                    flex: 9,
                    child: ListView.builder(
                      key: ViewPayInSlipWidgetKeys.listview,
                      itemCount: state.viewPayInSlips.length,
                      itemBuilder: (BuildContext context, int index) {
                        return ViewPayInSlipCardWidget(
                          viewPayInSlipEntity: state.viewPayInSlips[index],
                          onTapCard: () {
                            collectionGlobalNavigatorKey.currentState?.push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return BlocProvider(
                                    create: (context) => PISDetailsBloc()
                                      ..add(
                                        GetPISDetailsEvent(
                                          pisDetailsRequestModel:
                                              PISDetailsRequestModel(
                                                  payInSlipNo: state
                                                      .viewPayInSlips[index]
                                                      .payInSlipNo),
                                        ),
                                      ),
                                    child: PISDetailsScreen(
                                        viewPayInSlipEntity:
                                            state.viewPayInSlips[index],
                                        isHaveRejectedPIS: (state.pisTypeCount[
                                                    ViewPayInSlipType
                                                        .rejected] ??
                                                0) >
                                            0),
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),
                  )
                else
                  NoDataFoundWidget(),
              ],
            );
          } else {
            return NoDataFoundWidget();
          }
        },
      ),
    );
  }
}
