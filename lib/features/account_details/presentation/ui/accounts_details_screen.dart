import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_strings.dart";
import "../../data/model/account_details_request_model.dart";
import "../bloc/account_details_bloc.dart";
import "components/account_details_accordions_widget.dart";
import "components/customer_details_widget.dart";

class AccountDetailsScreen extends StatelessWidget {
  final String hpaNumber;

  const AccountDetailsScreen({super.key, required this.hpaNumber});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountDetailsBloc()
        ..add(GetAccountDetailsEvent(
            accountDetailsRequestModel:
                AccountDetailsRequestModel(hpaNumber: hpaNumber))),
      child: AccountDetailsView(
        hpaNumber: hpaNumber,
      ),
    );
  }
}

class AccountDetailsView extends StatefulWidget {
  final String hpaNumber;
  const AccountDetailsView({Key? key, required this.hpaNumber})
      : super(key: key);

  @override
  State<AccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<AccountDetailsView> {
  bool showBackToTopButton = false;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(() {
        double maxHeight = _scrollController.position.maxScrollExtent >= 100
            ? 100
            : _scrollController.position.maxScrollExtent;
        setState(() {
          if (_scrollController.offset >= maxHeight) {
            showBackToTopButton = true; // show the back-to-top button
          } else {
            showBackToTopButton = false; // hide the back-to-top button
          }
        });
      });
  }

// This function is triggered when the user presses the back-to-top button
  void scrollToTop() {
    _scrollController.animateTo(0,
        duration: Duration(milliseconds: 500), curve: Curves.linear);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: showBackToTopButton
          ? Container(
              margin: EdgeInsets.only(right: Constants.kSize8),
              child: FloatingActionButton(
                onPressed: scrollToTop,
                backgroundColor: context.getColor(AppColor.primary_white),
                foregroundColor: context.getColor(AppColor.secondary_blue),
                child: Icon(
                  FOSIcons.up_arrow_vector,
                  size: Constants.kSize14,
                ),
              ),
            )
          : SizedBox(),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kAccountDetailsTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem<int>(
                  value: 0,
                  child: Text(kRaise_a_Ticket),
                ),
                PopupMenuItem<int>(
                  value: 1,
                  child: Text(kAddContactNumber),
                ),
                PopupMenuItem<int>(
                  value: 2,
                  child: Text(kAdd_Address),
                ),
              ];
            },
            onSelected: (value) {},
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
              child: Icon(
                FOSIcons.kebab_menu,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel: "menuIcon",
              ),
            ),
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
        controller: _scrollController,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: 360,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          context
                              .getAsset(AppAsset.offer_details_background)
                              .toString(),
                          package: "dls"),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                BlocConsumer<AccountDetailsBloc, AccountDetailsState>(
                  listener: (context, state) {
                    var msg="";
                    if (state is AccountDetailsOnlineCallSuccessState) {
                      msg = "Placed the call";
                    }else if(state is AccountDetailsOnlineCallFailureState){
                      msg = "Failed to place call";
                    }else if(state is NoContactDetailFoundState){
                      msg = state.errorMessage;
                    }
                    if(msg !=""){
                      var snackBar = SnackBar(
                          content: Text(msg));
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    }
                  },
                  builder: (context, state) {
                    if (state is AccountDetailsCompletedState) {
                      return Container(
                        padding: const EdgeInsets.all(Constants.kSize24),
                        child: Column(
                          children: [
                            CustomerDetailsWidget(
                                accountDetailsEntity:
                                    state.accountDetailsEntity,
                                hpaNumber: widget.hpaNumber),
                            const SizedBox(
                              height: Constants.kPadding24,
                            ),
                            AccountDetailsAccordionsWidget(
                              entity: state.accountDetailsEntity,
                            ),
                            const SizedBox(
                              height: Constants.kSize48,
                            ),
                          ],
                        ),
                      );
                    } else if (state is AccountDetailsLoadingState ||
                        state is AccountDetailsInitialState) {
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
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
