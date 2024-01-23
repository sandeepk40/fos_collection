import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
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
  const ViewPayInSlipScreen({
    super.key,
  });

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
                collectionGlobalNavigatorKey.currentState
                    ?.push(MaterialPageRoute(builder: (context) {
                  return RaiseATicketScreen();
                }));
              })
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.pop(context);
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
            if (state.viewPayInSlips.isNotEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        top: Constants.kPadding20,
                        left: Constants.kPadding10,
                        bottom: Constants.kPadding10),
                    child: CustomChipFilterListWidget(
                      key: ViewPayInSlipWidgetKeys.chipFilter,
                      onChipSelectionCallback: (val) {
                        BlocProvider.of<ViewPayInSlipBloc>(context).add(
                          OnTapFliterViewPaySlipTypeEvent(
                            CommonUtils.getViewPayInSlipType(val),
                          ),
                        );
                      },
                      defaultSelection: ViewPayInSlipType.all.text,
                      chipFilterOption: ViewPayInSlipType.values
                          .map((e) => e.name.capitalize())
                          // "${e.name.capitalize()} (${state.viewPayInSlips.where((element) => e == ViewPayInSlipType.all ? true : element.statusType == e).toList().length})")
                          .toList(),
                    ),
                  ),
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
                                              state.viewPayInSlips[index]),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                      ))
                ],
              );
            } else {
              return NoDataFoundWidget();
            }
          } else {
            return NoDataFoundWidget();
          }
        },
      ),
    );
  }
}
