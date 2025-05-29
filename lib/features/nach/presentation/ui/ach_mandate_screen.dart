import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "components/nach_status_dialog_widget.dart";
import "scan_nach_screen.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../common/components/contact_numbers_widget.dart";
import "../../nach_constants.dart";
import "../../nach_widget_keys.dart";
import "../bloc/ach_mandate_bloc.dart";
import "../bloc/ach_mandate_event.dart";
import "../bloc/ach_mandate_state.dart";
import "components/ach_mandate_widget.dart";

class ACHMandateScreen extends StatelessWidget {
  final List<ContactNumberEntity> listContactNumber;
  final List<ContactAddressEntity>? listAddresses;
  final double installmentAmount;
  final String loanAccountNumber;
  final String bankAccountNumber;

  ACHMandateScreen(
      {super.key,
      required this.listContactNumber,
      required this.listAddresses,
      required this.installmentAmount,
      required this.loanAccountNumber,
      required this.bankAccountNumber});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ACHMandateBloc()
        ..add(ACHMandateInitialEvent(
            listContactNumber: listContactNumber,
            installmentAmount: installmentAmount,
            loanAccountNumber: loanAccountNumber,
            bankAccountNumber: bankAccountNumber)),
      child: ACHMandateView(
        listContactNumber: listContactNumber,
        listContactAddresses: listAddresses ?? [],
      ),
    );
  }
}

class ACHMandateView extends StatelessWidget {
  final List<ContactNumberEntity>? listContactNumber;
  final List<ContactAddressEntity>? listContactAddresses;

  const ACHMandateView(
      {super.key, this.listContactNumber, this.listContactAddresses});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ACHMandateBloc, ACHMandateState>(
        listener: (context, state) {
      switch (state.status) {
        case ACHMandateStatus.failure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        case ACHMandateStatus.eMandateSuccess:
          _showSuccessPopUp(context, state.selectedAchValue);
          break;
        case ACHMandateStatus.eMandateFailure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        default:
          break;
      }
    }, builder: (context, state) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.allocatedAccountLocalization.achMandate,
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
                onItemSelected: (onItemSelected) {
                  switch (onItemSelected) {
                    case 0:
                      {
                        collectionGlobalNavigatorKey.currentState
                            ?.push(MaterialPageRoute(
                              settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                              builder: (context) {
                          return RaiseATicketScreen();
                        }));
                      }
                  }
                }),
          ],
          leadingIcon: IconButton(
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel:
                  context.collectionCommonLocalization.backButtonLabelText,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: state.status == ACHMandateStatus.failure
            ? IgnorePointer()
            : Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(Constants.kPadding16),
                        child: Text(
                          context.allocatedAccountLocalization.selectAchMandate,
                          style: TextStyle(
                              fontSize: Constants.kSize14,
                              fontWeight: FontWeight.w600,
                              color: context.getColor(AppColor.primary_black)),
                        ),
                      ),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: Constants.kPadding8,
                                left: Constants.kPadding14,
                                right: Constants.kPadding14),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: state.achMandateList.length,
                              itemBuilder: (context, index) {
                                return ACHMandateWidget(
                                  isValidACH: state.isUPIValid,
                                  selectedAchValue: state.selectedAchValue,
                                  achName: state.achMandateList[index],
                                  onNachSelectedValue: (selectedValue) {
                                    if ((selectedValue == NACHConstants.kUpi &&
                                            state.isUPIValid) ||
                                        selectedValue ==
                                            NACHConstants.kScanNach) {
                                      return;
                                    }
                                    context.read<ACHMandateBloc>().add(
                                        SelectACHValueEvent(
                                            selectedAchValue: selectedValue));
                                  },
                                );
                              },
                            ),
                          ),
                          Visibility(
                            visible: state.selectedAchValue !=
                                NACHConstants.kScanNach,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  right: Constants.kPadding14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: Constants.kPadding14),
                                    child: Text(
                                      context.allocatedAccountLocalization
                                          .mobileNumber,
                                      style: TextStyle(
                                          fontSize: Constants.kSize14,
                                          fontWeight: FontWeight.w600,
                                          color: context.getColor(
                                              AppColor.primary_black)),
                                    ),
                                  ),
                                  ContactNumbersWidget(
                                    isContactVisible: true,
                                    hintText: context
                                        .collectionCommonLocalization
                                        .selectAContactText,
                                    contactNumberList: listContactNumber ?? [],
                                    contactNumberText:
                                        state.selectedContactNumber,
                                    onSelectedContactNumber: (selectedIndex) {
                                      context.read<ACHMandateBloc>().add(
                                          SelectACHContactEvent(
                                              selectContactIndex:
                                                  selectedIndex));
                                    },
                                    onSelectedNewNumber: () {
                                      collectionGlobalNavigatorKey.currentState
                                          ?.push(MaterialPageRoute(
                                            settings: RouteSettings(name: AppRouteNames.addContactScreen),
                                              builder: (context) {
                                        return AddContactScreen(
                                          primaryAddressEntity: CommonUtils
                                              .getPrimaryAddressAccountDetails(
                                                  listContactAddresses),
                                          hpaNumber: state.loanAccountNumber,
                                          contactNumberList:
                                              listContactNumber ?? [],
                                        );
                                      }));
                                    },
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      )),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(Constants.kPadding8),
                            child: Text(
                              context.allocatedAccountLocalization
                                  .eMandateENachUPILinkText,
                              style: TextStyle(
                                fontSize: Constants.kSize14,
                                color: context.getColor(AppColor.primary_black),
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(Constants.kPadding8),
                            decoration: BoxDecoration(
                              color: context.getColor(AppColor.primary_white),
                              borderRadius: BorderRadius.only(
                                  topLeft:
                                      Radius.circular(Constants.kPadding12),
                                  topRight:
                                      Radius.circular(Constants.kPadding12)),
                              boxShadow: [
                                BoxShadow(
                                  color: context
                                      .getColor(AppColor.primary_light_grey2),
                                  spreadRadius: Constants.kSize2,
                                  blurRadius: Constants.kSize5,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: Constants.kPadding12,
                                right: Constants.kPadding16,
                                left: Constants.kPadding16,
                              ),
                              child: FilledButtonWidget(
                                  title: context
                                      .allocatedAccountLocalization.proceed,
                                  width: Constants.kSize128,
                                  onButtonPress: state.selectedAchValue ==
                                              NACHConstants.kScanNach ||
                                          (state.selectedAchValue !=
                                                  NACHConstants.kScanNach &&
                                              state.selectedContactNumber
                                                  .isNotEmpty)
                                      ? () {
                                          _proceedButtonAction(
                                              context, state.selectedAchValue);
                                        }
                                      : null),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (state.showLoader == true) ...[
                    Container(
                      key: ValueKey("k_showLoader_ImageViewWidget"),
                      color: Colors.transparent,
                      child: Center(
                        child: ImageViewWidget(
                          asset: AppAsset.circular_loader,
                          height: Constants.kSize60,
                          width: Constants.kSize60,
                        ),
                      ),
                    )
                  ],
                ],
              ),
      );
    });
  }

  void _proceedButtonAction(BuildContext context, String selectedAchValue) {
    switch (selectedAchValue) {
      case NACHConstants.kEMandate:
        _getEMandateUPIStatus(context);
        break;
      case NACHConstants.kENach:
        _getEMandateUPIStatus(context);
        break;
      case NACHConstants.kScanNach:
        Navigator.push(
          context,
          MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.scanNatchScreen),
            builder: (context) => const ScanNatchScreen()),
        );
        break;
      case NACHConstants.kUpi:
        _getEMandateUPIStatus(context);
        break;
      default:
        break;
    }
  }

  void _getEMandateUPIStatus(BuildContext context) {
    context.read<ACHMandateBloc>().add(ACHProceedButtonEvent());
  }

  void _showSuccessPopUp(BuildContext buildContext, String selectedAchValue) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return NACHStatusDialogWidget(
          key: NachWidgetKeys.pennyDropDialogKey,
          image: AppAsset.document_success,
          title:
              context.allocatedAccountLocalization.linkSentToRegisteredMobile,
          additionalText: selectedAchValue == NACHConstants.kENach
              ? context.allocatedAccountLocalization.eNachAdditionalText
              : "",
          secondaryButtonTitle: context.allocatedAccountLocalization.okText,
          onSecondaryButtonClick: () {
            _navigateToAccountDetailsScreen(context);
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            _navigateToAccountDetailsScreen(context);
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _navigateToAccountDetailsScreen(BuildContext context) {
    Navigator.of(context).pop();
    collectionGlobalNavigatorKey.currentState?.popUntil((route) {
      return route.settings.name == AppRouteNames.accountDetails ||
          route.isFirst;
    });
  }
}
