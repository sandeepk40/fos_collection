import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/components/transperent_loader_widget.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "../../../nach/presentation/bloc/select_bank_account_event.dart";
import "../../domain/entities/nach_enums.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../../domain/entities/verify_account_status_response_entity.dart";
import "../../nach_constants.dart";
import "../../nach_widget_keys.dart";
import "../bloc/select_bank_account_bloc.dart";
import "ach_mandate_screen.dart";
import "components/add_contact_bottom_sheet.dart";
import "components/bank_account_widget.dart";
import "components/nach_status_dialog_widget.dart";

class SelectBankAccountScreen extends StatelessWidget {
  final Map<String, String> borrowerCoBorrowersMap;
  final List<ContactNumberEntity> listContactNumber;
  final List<ContactAddressEntity>? listContactAddresses;
  final String hpaNumber;
  final bool isIndividual;
  final double installmentAmount;

  SelectBankAccountScreen({
    super.key,
    required this.borrowerCoBorrowersMap,
    required this.listContactNumber,
    this.listContactAddresses,
    required this.hpaNumber,
    required this.isIndividual,
    required this.installmentAmount,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SelectBankAccountBloc()
        ..add(SelectBankAccountInitialEvent(
            hpaNumber: hpaNumber,
            borrowerCoBorrowersMap: borrowerCoBorrowersMap,
            isIndividual: isIndividual)),
      child: SafeArea(
        child: SelectBankAccountView(
          listContactAddresses: listContactAddresses,
          borrowerCoBorrowersMap: borrowerCoBorrowersMap,
          listContactNumber: listContactNumber,
          installmentAmount: installmentAmount,
        ),
      ),
    );
  }
}

class SelectBankAccountView extends StatelessWidget {
  final Map<String, String>? borrowerCoBorrowersMap;
  final List<ContactNumberEntity>? listContactNumber;
  final List<ContactAddressEntity>? listContactAddresses;
  final double? installmentAmount;

  const SelectBankAccountView(
      {super.key,
      this.borrowerCoBorrowersMap,
      this.listContactNumber,
      this.listContactAddresses,
      this.installmentAmount});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SelectBankAccountBloc, SelectBankAccountState>(
        listener: (context, state) {
      switch (state.status) {
        case SelectBankAccountStatus.participateBankListSuccess:
        case SelectBankAccountStatus.failure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        case SelectBankAccountStatus.participateBankListFailure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        case SelectBankAccountStatus.pennyDropNameMatchSuccess:
          Navigator.of(context).pop();
          _pennyDropPopup(context,
              nameMatchResponseEntity: state.nameMatchResponseEntity,
              accountState: state);
          break;
        case SelectBankAccountStatus.pennyDropFailure:
          Navigator.of(context).pop();
          _pennyDropPopup(context,
              errorMessage: context.allocatedAccountLocalization.technicalError,
              accountState: state);
          break;
        case SelectBankAccountStatus.pennyDropAlreadyCompleted:
          _pennyDropPopup(context,
              nameMatchResponseEntity: state.nameMatchResponseEntity,
              accountState: state);
          break;
        default:
          break;
      }
    }, buildWhen: (previous, current) {
      return current.status !=
              SelectBankAccountStatus.showAddAccountBottomSheet ||
          current.status != SelectBankAccountStatus.addBankAccountSuccess ||
          current.status != SelectBankAccountStatus.addBankAccountFailure;
    }, builder: (context, state) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.allocatedAccountLocalization.selectBankAccount,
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
                        collectionGlobalNavigatorKey.currentState?.push(
                            MaterialPageRoute(
                                settings: RouteSettings(
                                    name: AppRouteNames.raiseATicketScreen),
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
        body: state.status == SelectBankAccountStatus.loading
            ? Center(child: CustomLoadingIndicator())
            : state.status == SelectBankAccountStatus.failure
                ? IgnorePointer()
                : Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          getBankAccountList(state
                                  .selectBankAccountListEntity?.accountList)
                              ? Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(
                                            Constants.kPadding14),
                                        child: Text(
                                          context.allocatedAccountLocalization
                                              .selectRepaymentBankAccount,
                                          style: TextStyle(
                                              fontSize: Constants.kSize14,
                                              fontWeight: FontWeight.w600,
                                              color: context.getColor(
                                                  AppColor.primary_black)),
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: Constants.kPadding8,
                                              left: Constants.kPadding14,
                                              right: Constants.kPadding14),
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              SelectBankAccountEntity? entity =
                                                  state
                                                      .selectBankAccountListEntity
                                                      ?.accountList[index];
                                              return BankAccountWidget(
                                                selectBankAccountEntity: entity,
                                                selectedAccount:
                                                    state.selectedAccount,
                                                selectBankAccount: (value) {
                                                  if (entity?.isRegistered !=
                                                      false) {
                                                    context
                                                        .read<
                                                            SelectBankAccountBloc>()
                                                        .add(OnChangeSelectBankAccountEvent(
                                                            selectedAccount:
                                                                value,
                                                            selectAccountIndex:
                                                                index));
                                                  }
                                                },
                                                editBankAccountTapped: () {
                                                  context
                                                      .read<
                                                          SelectBankAccountBloc>()
                                                      .add(
                                                        EditBankAccountEvent(
                                                            entity),
                                                      );
                                                  showAddBankAccountBottomSheet(
                                                      context, entity);
                                                },
                                              );
                                            },
                                            itemCount: state
                                                .selectBankAccountListEntity
                                                ?.accountList
                                                .length,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Expanded(
                                  child: NoDataFoundWidget(),
                                ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              getBankAccountList(state
                                      .selectBankAccountListEntity?.accountList)
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                          left: Constants.kPadding16,
                                          right: Constants.kPadding16,
                                          bottom: Constants.kPadding8),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: Constants.kPadding12),
                                              child: InkWell(
                                                onTap: () {
                                                  context
                                                      .read<
                                                          SelectBankAccountBloc>()
                                                      .add(
                                                          GetParticipatingBankListEvent());
                                                },
                                                child: Text(
                                                  context
                                                      .allocatedAccountLocalization
                                                      .participatingBanksList,
                                                  style: TextStyle(
                                                    color: context.getColor(
                                                        AppColor
                                                            .secondary_blue),
                                                    decoration: TextDecoration
                                                        .underline,
                                                  ),
                                                ),
                                              )),
                                          Text(
                                            context.allocatedAccountLocalization
                                                .customersAccountWillBeCredited,
                                            style: TextStyle(
                                              fontSize: Constants.kSize14,
                                              color: context.getColor(
                                                  AppColor.primary_black),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : IgnorePointer(),
                              Container(
                                padding: EdgeInsets.all(Constants.kPadding16),
                                decoration: BoxDecoration(
                                  color:
                                      context.getColor(AppColor.primary_white),
                                  borderRadius: BorderRadius.only(
                                      topLeft:
                                          Radius.circular(Constants.kPadding10),
                                      topRight: Radius.circular(
                                          Constants.kPadding10)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.13),
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset: Offset(0, 0),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            top: Constants.kPadding20,
                                            left: Constants.kPadding12,
                                            bottom: Constants.kPadding12),
                                        child: OutlinedButtonWidget(
                                          title: context
                                              .allocatedAccountLocalization
                                              .addNewAccount,
                                          height: Constants.kSize40,
                                          width: Constants.kSize128,
                                          onButtonPress: () {
                                            showAddBankAccountBottomSheet(
                                                context, null);
                                          },
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: Constants.kSize20,
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            top: Constants.kPadding20,
                                            right: Constants.kPadding12,
                                            bottom: Constants.kPadding12),
                                        child: FilledButtonWidget(
                                          title: context
                                              .allocatedAccountLocalization
                                              .proceed,
                                          width: Constants.kSize128,
                                          onButtonPress: getBankAccountList(state
                                                      .selectBankAccountListEntity
                                                      ?.accountList) &&
                                                  state.selectedAccount
                                                      .isNotEmpty
                                              ? () {
                                                  if (state.selectAccountIndex !=
                                                          -1 &&
                                                      state.selectBankAccountListEntity !=
                                                          null &&
                                                      (state
                                                              .selectBankAccountListEntity
                                                              ?.accountList
                                                              .isNotEmpty ??
                                                          false)) {
                                                    if (state
                                                            .selectBankAccountListEntity!
                                                            .accountList[state
                                                                .selectAccountIndex]
                                                            .isRegistered !=
                                                        true) {
                                                      _showPleaseWaitDialog(
                                                          message: NACHConstants
                                                              .kPleaseWait,
                                                          buildContext:
                                                              context);
                                                    }
                                                    context.read<SelectBankAccountBloc>().add(ProceedButtonEvent(
                                                        selectBankAccountEntity: state
                                                                .selectBankAccountListEntity!
                                                                .accountList[
                                                            state
                                                                .selectAccountIndex],
                                                        isPennyDropCompleted: state
                                                                .selectBankAccountListEntity!
                                                                .accountList[state
                                                                    .selectAccountIndex]
                                                                .isRegistered ??
                                                            false));
                                                  }
                                                }
                                              : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      if (state.status ==
                          SelectBankAccountStatus.participateBankListLoading)
                        Center(
                          child: TransparentLoaderWidget(),
                        )
                    ],
                  ),
      );
    });
  }

  bool getBankAccountList(List<SelectBankAccountEntity>? list) {
    return list?.isNotEmpty ?? false ? true : false;
  }

  void _showPleaseWaitDialog(
      {required String message, required BuildContext buildContext}) {
    showDialog(
      useRootNavigator: false,
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
        );
      },
      barrierDismissible: false,
    );
  }

  void showAddBankAccountBottomSheet(
      BuildContext buildContext, SelectBankAccountEntity? entity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,
      context: buildContext,
      builder: (context) {
        return BlocProvider.value(
          value: BlocProvider.of<SelectBankAccountBloc>(buildContext),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Constants.kPadding16),
                topRight: Radius.circular(Constants.kPadding16)),
            child: Scaffold(
              key: bottomSheetScaffoldKey,
              body: AddContactBottomSheet(
                entity: entity,
                borrowerCoBorrowersMap: borrowerCoBorrowersMap,
                onSelectCustomerType: (customerType) {
                  buildContext.read<SelectBankAccountBloc>().add(
                      SelectTypeOfCustomerEvent(
                          customerType: customerType,
                          borrowerCoBorrowersMap: borrowerCoBorrowersMap));
                },
                clearDropDownValues: () {
                  buildContext
                      .read<SelectBankAccountBloc>()
                      .add(ClearDropDownValuesEvent());
                },
                onChangeAccountNumber: (accountNumber, confirmAccountNumber) {
                  buildContext.read<SelectBankAccountBloc>().add(
                      ValidateAccountNumberEvent(
                          accountNumber: accountNumber,
                          confirmAccountNumber: confirmAccountNumber));
                },
                onIFSCConfirm: (String ifscCode) {
                  buildContext.read<SelectBankAccountBloc>().add(
                        ValidateIFSCCodeEvent(ifscCode: ifscCode),
                      );
                },
                onChangeIFSCCode: (String ifscCode) {
                  buildContext.read<SelectBankAccountBloc>().add(
                        OnChangeIFSCCodeEvent(ifscCode: ifscCode),
                      );
                },
                onSelectAccountType: (String accountType) {
                  buildContext.read<SelectBankAccountBloc>().add(
                        SelectTypeOfAccountEvent(accountType: accountType),
                      );
                },
                onSaveAccount: () {
                  buildContext.read<SelectBankAccountBloc>().add(
                        SaveBankAccountEvent(),
                      );
                },
                onSubmitSuccess: (hpaNumber, borrowerCoBorrowersMap) {
                  buildContext
                      .read<SelectBankAccountBloc>()
                      .add(ClearDropDownValuesEvent());
                  Navigator.of(context).pop();
                  if (borrowerCoBorrowersMap != null) {
                    buildContext.read<SelectBankAccountBloc>().add(
                        SelectBankAccountInitialEvent(
                            hpaNumber: hpaNumber,
                            borrowerCoBorrowersMap: borrowerCoBorrowersMap));
                  }
                },
                onSubmitFailure: (String errorMsg) {
                  bottomSheetScaffoldKey.currentState?.context
                      .showSnackBarView(errorMsg);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  void _pennyDropPopup(BuildContext buildContext,
      {required SelectBankAccountState accountState,
      VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity,
      String? errorMessage}) {
    PennyDropNameMatchingType? nameMatchingType =
        nameMatchResponseEntity?.getPennyDropNameMatchCase();
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return NACHStatusDialogWidget(
          key: NachWidgetKeys.pennyDropDialogKey,
          image: (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid &&
                  nameMatchingType == PennyDropNameMatchingType.above80
              ? AppAsset.document_success
              : AppAsset.document_failed,
          title: (errorMessage?.isNotEmpty ?? false)
              ? errorMessage ?? ""
              : (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid
                  ? getPennyDropTitle(
                      nameMatchingType, errorMessage ?? "", context)
                  : nameMatchResponseEntity?.errorMessage ?? "",
          beneficiaryName:
              (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid
                  ? getPennyDropBeneficiaryName(
                      nameMatchingType, context, nameMatchResponseEntity)
                  : "",
          accountStatus:
              (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                              "") ==
                          NACHConstants.kValid &&
                      nameMatchingType != PennyDropNameMatchingType.below60
                  ? context.allocatedAccountLocalization.active
                  : "",
          additionalText: accountState.tryAgainButtonCount ==
                  NACHConstants.kTryAgainCount
              ? context.allocatedAccountLocalization.pleaseTryAfterSomeTime
              : getAdditionalText(
                  nameMatchingType: nameMatchingType,
                  context: context,
                  pennyDropStatus: nameMatchResponseEntity?.statusAsPerSource
                          ?.toLowerCase() ??
                      ""),
          declarationText:
              (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid
                  ? getDeclarationText(nameMatchingType, context)
                  : "",
          secondaryButtonTitle: getSecondaryButtonTitle(
              accountState: accountState,
              errorMessage: errorMessage,
              nameMatchResponseEntity: nameMatchResponseEntity,
              nameMatchingType: nameMatchingType,
              context: context),
          onSecondaryButtonClick: () {
            if (errorMessage?.isNotEmpty ?? false) {
              _showPleaseWaitDialog(
                  message: NACHConstants.kPleaseWait,
                  buildContext: buildContext);
              buildContext.read<SelectBankAccountBloc>().add(ProceedButtonEvent(
                  selectBankAccountEntity: accountState
                      .selectBankAccountListEntity!
                      .accountList[accountState.selectAccountIndex],
                  isTryAgain: true));
              Navigator.of(context).pop();
            } else if ((nameMatchResponseEntity?.statusAsPerSource
                            ?.toLowerCase() ??
                        "") !=
                    NACHConstants.kValid ||
                nameMatchingType == PennyDropNameMatchingType.below60) {
              Navigator.of(context).pop();
              if ((nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                      "") ==
                  NACHConstants.kInValid) {
                if (borrowerCoBorrowersMap != null) {
                  buildContext.read<SelectBankAccountBloc>().add(
                      SelectBankAccountInitialEvent(
                          hpaNumber: accountState.hpaNumber,
                          borrowerCoBorrowersMap: borrowerCoBorrowersMap!));
                }
              }
            } else {
              Navigator.of(context).pop();
              if (accountState.selectAccountIndex != -1 &&
                  accountState.selectBankAccountListEntity != null &&
                  (accountState.selectBankAccountListEntity?.accountList
                          .isNotEmpty ??
                      false)) {
                collectionGlobalNavigatorKey.currentState?.push(
                    MaterialPageRoute(
                        settings:
                            RouteSettings(name: AppRouteNames.aCHMandateScreen),
                        builder: (context) {
                          return ACHMandateScreen(
                            listAddresses: listContactAddresses,
                            loanAccountNumber: accountState.hpaNumber,
                            listContactNumber: listContactNumber ?? [],
                            installmentAmount: installmentAmount ?? 0.0,
                            bankAccountNumber: accountState
                                    .selectBankAccountListEntity
                                    ?.accountList[
                                        accountState.selectAccountIndex]
                                    .accountNumber ??
                                "",
                          );
                        }));
              }
            }
          },
          primaryButtonTitle: (errorMessage?.isNotEmpty ?? false) ||
                  nameMatchingType == PennyDropNameMatchingType.above80 ||
                  nameMatchingType == PennyDropNameMatchingType.below60 ||
                  (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") !=
                      NACHConstants.kValid
              ? ""
              : context.allocatedAccountLocalization.changeAccount,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            accountState.tryAgainButtonCount = 0;
          },
        );
      },
      barrierDismissible: false,
    );
  }

  String getSecondaryButtonTitle(
      {required SelectBankAccountState accountState,
      String? errorMessage,
      VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity,
      PennyDropNameMatchingType? nameMatchingType,
      required BuildContext context}) {
    return accountState.tryAgainButtonCount == NACHConstants.kTryAgainCount
        ? ""
        : (errorMessage?.isNotEmpty ?? false)
            ? context.allocatedAccountLocalization.tryAgain
            : (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                            "") ==
                        NACHConstants.kInValid ||
                    nameMatchingType == PennyDropNameMatchingType.below60
                ? context.allocatedAccountLocalization.changeAccount
                : (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                            "") ==
                        NACHConstants.kValid
                    ? context.allocatedAccountLocalization.proceed
                    : context.allocatedAccountLocalization.changeAccount;
  }

  String getPennyDropTitle(PennyDropNameMatchingType? nameMatchingType,
      String errorMessage, BuildContext context) {
    switch (nameMatchingType) {
      case PennyDropNameMatchingType.above80:
        return context.allocatedAccountLocalization.pennyDropSuccess;
      case PennyDropNameMatchingType.between60To80:
      case PennyDropNameMatchingType.below60:
        return context.allocatedAccountLocalization.nameMismatchFound;
      default:
        return errorMessage;
    }
  }

  String getPennyDropBeneficiaryName(
      PennyDropNameMatchingType? nameMatchingType,
      BuildContext context,
      VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity) {
    switch (nameMatchingType) {
      case PennyDropNameMatchingType.above80:
      case PennyDropNameMatchingType.between60To80:
        return nameMatchResponseEntity?.accountName ?? "";
      default:
        return "";
    }
  }

  String getAdditionalText(
      {PennyDropNameMatchingType? nameMatchingType,
      required BuildContext context,
      required String pennyDropStatus}) {
    if (nameMatchingType == PennyDropNameMatchingType.below60 ||
        (pennyDropStatus.isNotEmpty &&
            pennyDropStatus != NACHConstants.kValid)) {
      return context.allocatedAccountLocalization.provideOtherBank;
    }
    return "";
  }

  String getDeclarationText(
      PennyDropNameMatchingType? nameMatchingType, BuildContext context) {
    switch (nameMatchingType) {
      case PennyDropNameMatchingType.between60To80:
        return context.allocatedAccountLocalization.pennyDropCheckBoxText;
      default:
        return "";
    }
  }
}
