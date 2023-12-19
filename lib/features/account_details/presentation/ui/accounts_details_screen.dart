import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../data/model/account_details_request_model.dart";
import "../../domain/entities/account_details_entity.dart";
import "../bloc/account_details_bloc.dart";
import "components/account_details_accordions_widget.dart";
import "components/borrower_contact_widget.dart";
import "components/customer_details_widget.dart";
import "components/wrong_single_contact_widget.dart";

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
                    var msg = "";
                    if (state is AccountDetailsOnlineCallSuccessState) {
                      msg = "Placed the call";
                    } else if (state is AccountDetailsOnlineCallFailureState) {
                      msg = state.errorMessage; //"Failed to place call";
                    } else if (state is NoContactDetailFoundState) {
                      msg = state.errorMessage;
                    }
                    if (msg != "") {
                      var snackBar = SnackBar(content: Text(msg));
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    }
                    if (state is ShowBottomSheet) {
                      if (state.showBottomSheet) {
                        performActionOnClick(state.actionType, context,
                            state.accountDetailsEntity);
                      }
                    } else if (state is ShowWrongContactBottomSheet &&
                        state.showBottomSheet) {
                      showWrongContact(context, state.contactNumber ?? "");
                    } else if (state is SelectedCustomerNumber) {
                      if (state.actionType == ContactActionItemType.call) {
                        context.read<AccountDetailsBloc>().add(
                            OnlineCallClickEvent(
                                customerNumber: state.customerNumber));
                      }
                    }
                  },
                  builder: (context, state) {
                    if (state is AccountDetailsCompletedState) {
                      return Container(
                        padding: const EdgeInsets.all(Constants.kSize24),
                        child: Column(
                          children: [
                            CustomerDetailsWidget(
                              accountDetailsEntity: state.accountDetailsEntity,
                              hpaNumber: widget.hpaNumber,
                              onActionTap: (actionType) {
                                switch (actionType) {
                                  case ContactActionItemType.call:
                                    {
                                      context.read<AccountDetailsBloc>().add(
                                          DecideOnlineCall(
                                              borrowerDetailsEntity: state
                                                  .accountDetailsEntity
                                                  .borrowerDetailsEntity,
                                              contactActionItemType:
                                                  actionType));
                                      break;
                                    }
                                  case ContactActionItemType.whatsApp:
                                    // TODO: Handle this case.
                                    break;
                                  case ContactActionItemType.sms:
                                    // TODO: Handle this case.
                                    break;
                                  case ContactActionItemType.location:
                                    // TODO: Handle this case.
                                    break;
                                  case ContactActionItemType.viewStatCard:
                                    // TODO: Handle this case.
                                    break;
                                  case ContactActionItemType.recordPTPMOM:
                                    {
                                      RecordPtpHpaSearchEntity hpaNumberEntity =
                                          mapToHpaNumberEntity(
                                              state.accountDetailsEntity);
                                      return Navigator.push(context,
                                          MaterialPageRoute(builder: (context) {
                                        return BlocProvider(
                                          create: (context) => RecordPtpBloc(
                                              hpaNumberSearchEntity:
                                                  hpaNumberEntity),
                                          child: RecordPtpScreen(),
                                        );
                                      }));
                                    }
                                  case ContactActionItemType.collectPayment:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            builder: (context) {
                                      return BlocProvider(
                                        create: (context) => RecordPtpBloc(
                                            prefilledHpaNumber: state
                                                    .accountDetailsEntity
                                                    .hpaNumber ??
                                                "",
                                            isSendPaymentLinkStatus: false),
                                        child: RecordPtpScreen(),
                                      );
                                    }));
                                    break;
                                  case ContactActionItemType.paymentLink:
                                    performActionOnClick(actionType, context,
                                        state.accountDetailsEntity);
                                    break;
                                  default:
                                    break;
                                }
                              },
                            ),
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

  RecordPtpHpaSearchEntity mapToHpaNumberEntity(
      AccountDetailsEntity accountDetailsEntity) {
    return RecordPtpHpaSearchEntity(
      hpaNumber: accountDetailsEntity.hpaNumber,
      overDueAmount:
          accountDetailsEntity.loanDetailsEntity?.totalOverdue.toString(),
      contactNumberEntity:
          accountDetailsEntity.borrowerDetailsEntity?.contactNumbers,
      contactAddressEntity:
          accountDetailsEntity.borrowerDetailsEntity?.contactAddress,
      lineOfBusiness: accountDetailsEntity.loanDetailsEntity?.lineOfBusiness,
      contractStatus: accountDetailsEntity.loanDetailsEntity?.contractStatus,
      repoStatus: accountDetailsEntity.loanDetailsEntity?.repoStatus,
      customerEmail: "",
      //TODO: Need to add here not coming from API
      customerName: accountDetailsEntity.borrowerDetailsEntity?.name(),
      clusterId: accountDetailsEntity.borrowerDetailsEntity?.clusterId,
      legalInitiated: "",
      chequeReturnCharges:
          accountDetailsEntity.loanDetailsEntity?.chequeReturnCharges,
      aic: accountDetailsEntity.loanDetailsEntity?.aic,
      legalCharges: accountDetailsEntity.loanDetailsEntity?.legalCharges,
      vehicleReleaseCharges:
          accountDetailsEntity.loanDetailsEntity?.vehicleReleaseCharges,
      cashHandlingCharges:
          accountDetailsEntity.loanDetailsEntity?.cashHandlingCharges,
      currentDemand: accountDetailsEntity.loanDetailsEntity?.currentDemand,
      overdueDemand: accountDetailsEntity.loanDetailsEntity?.overdueDemand,
    );
  }

  Future<dynamic>? showWrongContact(
      BuildContext buildContext, String contactNumber) {
    return showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      context: context,
      builder: (context) {
        return WrongSingleContactWidget(
          contactNumber: contactNumber,
          onCallTapped: (contactNumber) {
            buildContext
                .read<AccountDetailsBloc>()
                .add(OnlineCallClickEvent(customerNumber: contactNumber));
          },
        );
      },
    );
  }

  Future<dynamic>? performActionOnClick(ContactActionItemType? actionItemType,
      BuildContext buildContext, AccountDetailsEntity? accountDetailsEntity) {
    switch (actionItemType) {
      case ContactActionItemType.sms:
      case ContactActionItemType.whatsApp:
      case ContactActionItemType.call:
        if (accountDetailsEntity?.borrowerDetailsEntity != null) {
          return showModalBottomSheet(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Constants.kPadding16),
                  topRight: Radius.circular(Constants.kPadding16)),
            ),
            context: context,
            builder: (context) {
              return BorrowerContactWidget(
                  borrowerDetailsEntity:
                      accountDetailsEntity!.borrowerDetailsEntity!,
                  actionItemType: actionItemType ?? ContactActionItemType.call,
                  onCallButtonTapped: (actionType, mobileNumber) {
                    buildContext.read<AccountDetailsBloc>().add(
                        OnlineCallClickEvent(customerNumber: mobileNumber));
                  });
            },
          );
        }
        break;
      case ContactActionItemType.recordPTPMOM:
        if (accountDetailsEntity != null) {
          RecordPtpHpaSearchEntity hpaNumberEntity =
              mapToHpaNumberEntity(accountDetailsEntity!);
          return collectionGlobalNavigatorKey.currentState
              ?.push(MaterialPageRoute(builder: (context) {
            return BlocProvider(
              create: (context) =>
                  RecordPtpBloc(hpaNumberSearchEntity: hpaNumberEntity),
              child: RecordPtpScreen(),
            );
          }));
        }
        break;
      case ContactActionItemType.paymentLink:
        RecordPtpHpaSearchEntity hpaNumberEntity =
            mapToHpaNumberEntity(accountDetailsEntity!);
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) => RecordPtpBloc(
                hpaNumberSearchEntity: hpaNumberEntity,
                isSendPaymentLinkStatus: true),
            child: RecordPtpScreen(),
          );
        }));
      default:
        return null;
    }
    return null;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
