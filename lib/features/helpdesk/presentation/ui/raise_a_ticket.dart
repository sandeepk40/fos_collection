import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/constants/app_strings.dart";
import "../bloc/helpdesc_bloc.dart";

class RaiseATicket extends StatelessWidget {
  const RaiseATicket({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HelpDescBloc(),
      child: RaiseATicketView(),
    );
  }
}

class RaiseATicketView extends StatefulWidget {
  const RaiseATicketView({Key? key}) : super(key: key);

  @override
  State<RaiseATicketView> createState() => RaiseATicketViewState();
}

class RaiseATicketViewState extends State<RaiseATicketView> {
  bool showBackToTopButton = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HelpDescBloc()..add(GetInitialValues()),
      child: Scaffold(
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            kRaiseATicket,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            IconButton(
              icon: Icon(
                FOSIcons.kebab_menu,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: "menuIcon",
              ),
              onPressed: () {},
            ),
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
        body: SingleChildScrollView(
          child: BlocConsumer<HelpDescBloc, HelpDescState>(
                    listener: (context, state) {

                    },
                    builder: (context, state) {
                      if (state is HelpDescLoadedState) {
                        return Container(
                          padding: const EdgeInsets.all(Constants.kSize24),
                          child: Column(
                            children: [
                              DropdownWidget(
                                dropdownItems:state.data.issueList.map((element) => element.issueName).toList(),
                                selectedItem: state.data.selectedIssue,
                                labelText: "Issue Type",
                                jsonKey: "",
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {
                                  int index = state.data.issueList.map((element) => element.issueName).toList().indexOf(selected??"");
                                  context.read<HelpDescBloc>().add(SetSelectedIssue(selected??"",index));
                                },
                              ),
                              DropdownWidget(
                                dropdownItems: state.data.selectedIssuePosition >=0 ? state.data.issueList[state.data.selectedIssuePosition].subIssues : [],
                                selectedItem: "",
                                labelText: "Sub Issue Type",
                                jsonKey: "",
                                isEditable: true,
                                isMandatory: true,
                                onDropDownSelection: (String? selected) {

                                },
                              ),
                              const SizedBox(
                                height: Constants.kSize48,
                              ),
                            ],
                          ),
                        );
                      } else if (state is HelpDescInitialState) {
                        return Positioned.fill(
                          child: Container(
                            height: double.infinity,
                            padding: const EdgeInsets.all(Constants.kSize24),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        );
                      } else {
                        return Positioned.fill(
                          child: Center(
                            child: Text(
                              kFailedText,
                              style: TextStyle(
                                  color: context.getColor(
                                    AppColor.primary_disabled_grey,
                                  ),
                                  fontSize: Constants.kSize16),
                            ),
                          ),
                        );
                      }
                    },
                  ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
