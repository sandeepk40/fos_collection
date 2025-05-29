import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
// import "../../../ticket_detail/presentation/ui/ticket_detail_screen.dart";
import "../bloc/helpdesk_ticket_bloc.dart";
import "components/helpdesk_ticket_widget.dart";
import "helpdesk_ticket_actions.dart";

class HelpDeskScreen extends StatelessWidget {
  const HelpDeskScreen({super.key, this.helpdeskActions, this.isBussiness});
  final HelpdeskActions? helpdeskActions;
  final bool? isBussiness;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HelpDeskTicketBloc(),
      child: HelpDeskView(
        helpdeskActions: helpdeskActions ?? HelpdeskActions(),
        isBusiness: isBussiness ?? false,
      ),
    );
  }
}

class HelpDeskView extends StatefulWidget {
  final HelpdeskActions? helpdeskActions;
  final bool? isBusiness;
  const HelpDeskView({super.key, this.helpdeskActions, this.isBusiness});

  @override
  State<HelpDeskView> createState() => _HelpDeskViewState();
}

class _HelpDeskViewState extends State<HelpDeskView> {
  @override
  void initState() {
    context.read<HelpDeskTicketBloc>().add(GetUserTicketEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.collectionCommonLocalization.helpdesk,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: widget.isBusiness == false
                    ? [
                        context.collectionCommonLocalization.raiseATicketText,
                        context
                            .allocatedAccountLocalization.addContactNumberText,
                        context.allocatedAccountLocalization.addAddressText
                      ]
                    : [context.collectionCommonLocalization.raiseATicketText],
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        widget.helpdeskActions?.onHelpDeskKebabMenuTap(context,
                            isBusiness: widget.isBusiness ?? false);
                      }
                  }
                }),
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
        body: Column(
          children: [
            Container(
              height: Constants.kPadding142,
              width: double.infinity,
              color: context.getColor(AppColor.secondary_light_blue2),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Constants.kPadding18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context
                          .collectionCommonLocalization.needHelpWithYourIssue,
                      style: AppFonts.georamaSemiBold16.copyWith(
                          color: context.getColor(AppColor.primary_dark_grey)),
                    ),
                    const SizedBox(height: Constants.kPadding8),
                    OutlinedButtonWidget(
                      title: context.collectionCommonLocalization.raiseTicket,
                      height: Constants.kSize40,
                      width: Constants.kSize128,
                      onButtonPress: () {
                        if (collectionGlobalNavigatorKey.currentState == null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                                builder: (context) => RaiseATicketScreen(
                                    isBusiness: widget.isBusiness ?? false)),
                          );
                        }
                        collectionGlobalNavigatorKey.currentState
                            ?.push(MaterialPageRoute(
                              settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                              builder: (context) {
                          return RaiseATicketScreen(
                            isBusiness: widget.isBusiness ?? false,
                          );
                        }));
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Constants.kPadding18),
            BlocBuilder<HelpDeskTicketBloc, GetUserTicketDataState>(
              buildWhen: (preState, currentState) {
                return ((currentState.status ==
                        HelpdeskTicketStateStatus.success ||
                    currentState.status == HelpdeskTicketStateStatus.loading ||
                    currentState.status ==
                        HelpdeskTicketStateStatus.noDataFound ||
                    currentState.status == HelpdeskTicketStateStatus.initial ||
                    currentState.status == HelpdeskTicketStateStatus.failure));
              },
              builder: (context, state) {
                if (state.status == HelpdeskTicketStateStatus.success) {
                  return Expanded(
                    child: DefaultTabController(
                      length: 2,
                      child: Column(
                        children: [
                          Material(
                            child: Container(
                              height: Constants.kPadding54,
                              color: context.getColor(AppColor.primary_white),
                              child: TabBar(
                                physics: const ClampingScrollPhysics(),
                                labelPadding: EdgeInsets.all(0),
                                labelColor: context
                                    .getColor(AppColor.primary_dark_grey),
                                labelStyle:
                                    Theme.of(context).textTheme.displayMedium,
                                unselectedLabelColor: context
                                    .getColor(AppColor.primary_dark_grey),
                                unselectedLabelStyle:
                                    Theme.of(context).textTheme.bodyMedium,
                                indicatorColor:
                                    context.getColor(AppColor.secondary_blue),
                                overlayColor:
                                    WidgetStateProperty.resolveWith<Color>(
                                  (states) => Colors.transparent,
                                ),
                                tabs: [
                                  Tab(
                                    child: Container(
                                      height: Constants.kPadding54,
                                      child: Align(
                                        child: Text(
                                          context.collectionCommonLocalization
                                              .open,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontSize: Constants.kSize16,
                                                color: context.getColor(
                                                  AppColor.primary_black,
                                                ),
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Tab(
                                    child: Container(
                                      height: Constants.kPadding54,
                                      child: Align(
                                        child: Text(
                                          context.collectionCommonLocalization
                                              .resolved,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontSize: Constants.kSize16,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                (state.listHelpdeskTicketOpen?.isNotEmpty ??
                                        false
                                    ? ListView.separated(
                                        padding: EdgeInsets.only(
                                            top: Constants.kPadding8,
                                            bottom: Constants.kPadding8),
                                        itemCount: state.listHelpdeskTicketOpen
                                                ?.length ??
                                            0,
                                        separatorBuilder:
                                            (BuildContext context, int index) =>
                                                const SizedBox(
                                          height: Constants.kPadding3,
                                        ),
                                        itemBuilder: (context, index) {
                                          return TicketCard(
                                            ticketID: state
                                                    .listHelpdeskTicketOpen?[
                                                        index]
                                                    .ticketId
                                                    .toString() ??
                                                "",
                                            issueType: state
                                                    .listHelpdeskTicketOpen?[
                                                        index]
                                                    .issueType ??
                                                "",
                                            issueSubType: state
                                                    .listHelpdeskTicketOpen?[
                                                        index]
                                                    .issueSubType ??
                                                "",
                                            createdOn: state
                                                    .listHelpdeskTicketOpen?[
                                                        index]
                                                    .createdOn ??
                                                "",
                                            onTapCard: () {
                                              widget.helpdeskActions
                                                  ?.navigateToTicketDetail(
                                                      context,
                                                      state
                                                              .listHelpdeskTicketOpen?[
                                                                  index]
                                                              .ticketId
                                                              .toString() ??
                                                          "",
                                                      isBusiness:
                                                          widget.isBusiness ??
                                                              false);
                                            },
                                          );
                                        },
                                      )
                                    : NoDataFoundWidget()),
                                (state.listHelpdeskTicketResolved?.isNotEmpty ??
                                        false
                                    ? ListView.separated(
                                        padding: EdgeInsets.only(
                                            top: Constants.kPadding8,
                                            bottom: Constants.kPadding8),
                                        itemCount: state
                                                .listHelpdeskTicketResolved
                                                ?.length ??
                                            0,
                                        separatorBuilder:
                                            (BuildContext context, int index) =>
                                                const SizedBox(
                                          height: Constants.kPadding3,
                                        ),
                                        itemBuilder: (context, index) {
                                          return TicketCard(
                                              ticketID: state
                                                      .listHelpdeskTicketResolved?[
                                                          index]
                                                      .ticketId
                                                      .toString() ??
                                                  "",
                                              issueType: state
                                                      .listHelpdeskTicketResolved?[
                                                          index]
                                                      .issueType ??
                                                  "",
                                              issueSubType: state
                                                      .listHelpdeskTicketResolved?[
                                                          index]
                                                      .issueSubType ??
                                                  "",
                                              createdOn: state
                                                      .listHelpdeskTicketResolved?[
                                                          index]
                                                      .createdOn ??
                                                  "",
                                              onTapCard: () {
                                                widget.helpdeskActions
                                                    ?.navigateToTicketDetail(
                                                        context,
                                                        state
                                                                .listHelpdeskTicketResolved?[
                                                                    index]
                                                                .ticketId
                                                                .toString() ??
                                                            "",
                                                        isBusiness:
                                                            widget.isBusiness ??
                                                                false);
                                              });
                                        },
                                      )
                                    : NoDataFoundWidget()),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                } else if (state.status ==
                    HelpdeskTicketStateStatus.noDataFound) {
                  return Expanded(child: NoDataFoundWidget());
                } else if (state.status == HelpdeskTicketStateStatus.loading ||
                    state.status == HelpdeskTicketStateStatus.initial) {
                  return const CustomLoadingIndicator();
                } else {
                  return Expanded(child: NoDataFoundWidget());
                }
              },
            ),
          ],
        ));
  }
}
