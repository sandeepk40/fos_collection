import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:localization/localization.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "../../../nach/presentation/bloc/select_bank_account_event.dart";
import "../../../widgets/custom_dialog_box_widget.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../../nach_constants.dart";
import "../../nach_widget_keys.dart";
import "../bloc/select_bank_account_bloc.dart";
import "components/add_contact_bottom_sheet.dart";
import "components/bank_account_widget.dart";
import "components/penny_drop_dialog_widget.dart";

class SelectBankAccountScreen extends StatelessWidget {
  final Map<String, String> borrowerCoBorrowersMap;
  final String hpaNumber;
  final bool isIndividual;
  SelectBankAccountScreen({
    super.key,
    required this.borrowerCoBorrowersMap,
    required this.hpaNumber,
    required this.isIndividual,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SelectBankAccountBloc()
        ..add(SelectBankAccountInitialEvent(
            hpaNumber: hpaNumber,
            borrowerCoBorrowersMap: borrowerCoBorrowersMap,
            isIndividual: isIndividual)),
      child: SelectBankAccountView(
        borrowerCoBorrowersMap: borrowerCoBorrowersMap,
      ),
    );
  }
}

class SelectBankAccountView extends StatelessWidget {
  final Map<String, String>? borrowerCoBorrowersMap;
  const SelectBankAccountView({super.key, this.borrowerCoBorrowersMap});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SelectBankAccountBloc, SelectBankAccountState>(
        listener: (context, state) {
      switch (state.status) {
        case SelectBankAccountStatus.failure:
          CommonUtils.showSnackBar(state.errorMessage, context);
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
                        collectionGlobalNavigatorKey.currentState
                            ?.push(MaterialPageRoute(builder: (context) {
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
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      getBankAccountList(
                              state.selectBankAccountListEntity?.accountList)
                          ? Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                                              state.selectBankAccountListEntity
                                                  ?.accountList[index];
                                          return BankAccountWidget(
                                            selectBankAccountEntity: entity,
                                            selectedAccount:
                                                state.selectedAccount,
                                            selectBankAccount: (value) {
                                              if (entity?.accountStatus !=
                                                  NACHConstants.kInActive) {
                                                context
                                                    .read<
                                                        SelectBankAccountBloc>()
                                                    .add(
                                                        OnChangeSelectBankAccountEvent(
                                                            selectedAccount:
                                                                value));
                                              }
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
                                                  .read<SelectBankAccountBloc>()
                                                  .add(
                                                      GetParticipatingBankListEvent());
                                            },
                                            child: Text(
                                              context
                                                  .allocatedAccountLocalization
                                                  .participatingBanksList,
                                              style: TextStyle(
                                                color: context.getColor(
                                                    AppColor.secondary_blue),
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          )),
                                      Text(
                                        context.allocatedAccountLocalization
                                            .customersAccountWillBeCredited,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ],
                                  ),
                                )
                              : IgnorePointer(),
                          Container(
                            padding: EdgeInsets.all(Constants.kPadding16),
                            decoration: BoxDecoration(
                              color: context.getColor(AppColor.primary_white),
                              borderRadius: BorderRadius.only(
                                  topLeft:
                                      Radius.circular(Constants.kPadding10),
                                  topRight:
                                      Radius.circular(Constants.kPadding10)),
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
                                        showAddBankAccountBottomSheet(context);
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
                                          .allocatedAccountLocalization.proceed,
                                      width: Constants.kSize128,
                                      onButtonPress: getBankAccountList(state
                                                  .selectBankAccountListEntity
                                                  ?.accountList) &&
                                              state.selectedAccount.isNotEmpty
                                          ? () {
                                              _pennyDropPopup(context);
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
      );
    });
  }

  bool getBankAccountList(List<SelectBankAccountEntity>? list) {
    return list?.isNotEmpty ?? false ? true : false;
  }

  void showAddBankAccountBottomSheet(BuildContext buildContext) {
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

  void _pennyDropPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PennyDropDialogWidget(
          key: NachWidgetKeys.pennyDropDialogKey,
          image: AppAsset.document_success,
          title: context.allocatedAccountLocalization.pennyDropSuccess,
          beneficiaryName: "Balram Naidu Shadija",
          accountStatus: context.allocatedAccountLocalization.active,
          additionalText: context.allocatedAccountLocalization.provideOtherBank,
          declarationText:
              context.allocatedAccountLocalization.pennyDropCheckBoxText,
          secondaryButtonTitle: context.allocatedAccountLocalization.proceed,
          onSecondaryButtonClick: () {
            Navigator.of(context).pop();
          },
          primaryButtonTitle:
              context.allocatedAccountLocalization.changeAccount,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
