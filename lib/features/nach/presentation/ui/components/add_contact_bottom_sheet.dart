import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/select_bank_account_entity.dart";
import "../../../nach_constants.dart";
import "../../../nach_widget_keys.dart";
import "../../bloc/select_bank_account_bloc.dart";
import "../../bloc/select_bank_account_state.dart";

class AddContactBottomSheet extends StatefulWidget {
  final Map<String, String>? borrowerCoBorrowersMap;
  final Function(String customerType) onSelectCustomerType;
  final Function(String accountType) onSelectAccountType;
  final Function(String accountNumber, String confirmAccountNumber)
      onChangeAccountNumber;
  final Function(String ifscCode) onChangeIFSCCode;
  final Function(String ifscCode) onIFSCConfirm;
  final Function clearDropDownValues;
  final Function onSaveAccount;
  final Function(String hpaNumber, Map<String, String>? borrowerCoBorrowersMap)
      onSubmitSuccess;
  final Function(String errorMsg) onSubmitFailure;
  SelectBankAccountEntity? entity;

  AddContactBottomSheet(
      {super.key,
      this.borrowerCoBorrowersMap,
      required this.onSelectCustomerType,
      required this.onSelectAccountType,
      required this.onChangeAccountNumber,
      required this.onChangeIFSCCode,
      required this.onIFSCConfirm,
      required this.onSaveAccount,
      required this.clearDropDownValues,
      required this.onSubmitSuccess,
      required this.onSubmitFailure,
      this.entity});

  @override
  State<AddContactBottomSheet> createState() => _AddContactBottomSheetState();
}

class _AddContactBottomSheetState extends State<AddContactBottomSheet> {
  TextEditingController? ifscCodeController;
  TextEditingController? bankNameController;
  TextEditingController? accountNumberController;
  TextEditingController? confirmAccountNumberController;
  TextEditingController? accountHolderNameController;

  @override
  void initState() {
    super.initState();
    ifscCodeController = TextEditingController();
    bankNameController = TextEditingController();
    accountNumberController = TextEditingController();
    confirmAccountNumberController = TextEditingController();
    accountHolderNameController = TextEditingController();
    if (widget.entity != null) {
      ifscCodeController?.text = widget.entity?.ifscCode ?? "";
      accountNumberController?.text = widget.entity?.accountNumber ?? "";
      confirmAccountNumberController?.text = widget.entity?.accountNumber ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SelectBankAccountBloc, SelectBankAccountState>(
        listener: (context, state) {
      if (state.status == SelectBankAccountStatus.addBankAccountSuccess) {
        widget.onSubmitSuccess(state.hpaNumber, state.borrowerCoBorrowersMap);
      } else if (state.status ==
          SelectBankAccountStatus.addBankAccountFailure) {
        widget.onSubmitFailure(state.errorMessage);
      }
    }, builder: (context, state) {
      accountHolderNameController?.text = state.accountName;
      bankNameController?.text = state.bankName;
      return Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: Constants.kPadding18,
            right: Constants.kPadding18),
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: Constants.kPadding16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.allocatedAccountLocalization
                                  .addNewAccountText,
                              style: AppFonts.georamaSemiBold20,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          FOSIcons.close,
                          color: context.getColor(AppColor.primary_dark_grey),
                        ),
                        onPressed: () {
                          widget.clearDropDownValues();
                          Navigator.of(context).pop();
                        },
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                        left: Constants.kPadding16,
                        right: Constants.kPadding16),
                    child: ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: Constants.kPadding8,
                          ),
                          child: DropdownMenuWidget(
                              key: NachWidgetKeys.typeOfCustomerDropDownVKey,
                              hintText: context
                                  .allocatedAccountLocalization.typeOfCustomer,
                              isMandatory: true,
                              selectedItem: state.customerType,
                              errorIcon: FOSIcons.error_icon,
                              errorText: kRequiredFieldMsg,
                              dropdownItems: widget.borrowerCoBorrowersMap?.keys
                                      .toList() ??
                                  [],
                              onSelected: (value) {
                                widget.onSelectCustomerType(value);
                              }),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding14),
                          child: OutlinedTextFieldWidgetV2(
                            padding: EdgeInsets.only(top: Constants.kSize6),
                            key: NachWidgetKeys.ifscCodeVKey,
                            hintText: "",
                            maxChars: 11,
                            maxLines: 1,
                            labelText:
                                context.allocatedAccountLocalization.ifscCode,
                            textEditingController:
                                ifscCodeController ?? TextEditingController(),
                            isMandatory: true,
                            helperIconData: FOSIcons.error_icon,
                            isError: state.ifscCodeErrMessage.isNotEmpty,
                            helperText: state.ifscCodeErrMessage,
                            isLeftPaddingRequired: false,
                            onChanged: (value) =>
                                widget.onChangeIFSCCode(value),
                          ),
                        ),
                        Visibility(
                          visible: state.showIFSCConfirmButton,
                          child: Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                                padding: const EdgeInsets.only(
                                    top: Constants.kPadding12),
                                child: InkWell(
                                  onTap: () => widget.onIFSCConfirm(
                                      ifscCodeController?.text ?? ""),
                                  child: Text(
                                    context
                                        .allocatedAccountLocalization.confirm,
                                    style: TextStyle(
                                      color: context
                                          .getColor(AppColor.secondary_blue),
                                    ),
                                  ),
                                )),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding14),
                          child: OutlinedTextFieldWidgetV2(
                            padding: EdgeInsets.only(top: Constants.kSize6),
                            key: NachWidgetKeys.bankNameKey,
                            hintText: "",
                            maxLines: 1,
                            labelText:
                                context.allocatedAccountLocalization.bankName,
                            textEditingController:
                                bankNameController ?? TextEditingController(),
                            isMandatory: true,
                            editEnabled: false,
                            isLeftPaddingRequired: false,
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding14),
                          child: OutlinedTextFieldWidgetV2(
                            padding: EdgeInsets.only(top: Constants.kSize6),
                            key: NachWidgetKeys.accountNumberKey,
                            hintText: "",
                            isError: state.accountNumberErrMessage.isNotEmpty,
                            helperIconData: FOSIcons.error_icon,
                            helperText: state.accountNumberErrMessage,
                            isLeftPaddingRequired: false,
                            maxLines: 1,
                            labelText: context
                                .allocatedAccountLocalization.accountNumber,
                            textEditingController: accountNumberController ??
                                TextEditingController(),
                            isMandatory: true,
                            obscureText: true,
                            obscuringCharacter: "X",
                            maxChars: NACHConstants.kAccountNumberMaxLength,
                            keyBoardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            onChanged: (accountNumber) {
                              widget.onChangeAccountNumber(accountNumber,
                                  confirmAccountNumberController?.text ?? "");
                            },
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding14),
                          child: OutlinedTextFieldWidgetV2(
                            padding: EdgeInsets.only(top: Constants.kSize6),
                            key: NachWidgetKeys.confirmAccountNumberKey,
                            hintText: "",
                            maxLines: 1,
                            maxChars: NACHConstants.kAccountNumberMaxLength,
                            helperText: state.confirmAccountNumberErrMessage,
                            isLeftPaddingRequired: false,
                            isError:
                                state.confirmAccountNumberErrMessage.isNotEmpty,
                            helperIconData: FOSIcons.error_icon,
                            keyBoardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            labelText: context.allocatedAccountLocalization
                                .confirmAccountNumber,
                            textEditingController:
                                confirmAccountNumberController ??
                                    TextEditingController(),
                            isMandatory: true,
                            onChanged: (confirmAccountNumber) {
                              widget.onChangeAccountNumber(
                                  accountNumberController?.text ?? "",
                                  confirmAccountNumber);
                            },
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding14),
                          child: OutlinedTextFieldWidgetV2(
                            padding: EdgeInsets.only(top: Constants.kSize6),
                            key: NachWidgetKeys.accountHolderNameKey,
                            hintText: "",
                            maxLines: 1,
                            labelText: context
                                .allocatedAccountLocalization.accountHolderName,
                            textEditingController:
                                accountHolderNameController ??
                                    TextEditingController(),
                            isMandatory: true,
                            editEnabled: false,
                            inputText: state.accountName,
                            isLeftPaddingRequired: false,
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding14),
                          child: DropdownMenuWidget(
                              key: NachWidgetKeys.accountTypeDropDownVKey,
                              hintText: context
                                  .allocatedAccountLocalization.accountType,
                              isMandatory: true,
                              selectedItem: state.accountType,
                              errorIcon: FOSIcons.error_icon,
                              errorText: kRequiredFieldMsg,
                              dropdownItems: [
                                NACHConstants.kSavings,
                                NACHConstants.kCurrent,
                              ],
                              onSelected: (String value) {
                                widget.onSelectAccountType(value);
                              }),
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: Constants.kPadding12,
                            left: Constants.kPadding12,
                            bottom: Constants.kPadding12),
                        child: OutlinedButtonWidget(
                          title: context.allocatedAccountLocalization.cancel,
                          height: Constants.kSize40,
                          width: Constants.kSize128,
                          onButtonPress: () {
                            widget.clearDropDownValues();
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      width: Constants.kSize8,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: Constants.kPadding12,
                            right: Constants.kPadding12,
                            bottom: Constants.kPadding12),
                        child: FilledButtonWidget(
                          title: context.allocatedAccountLocalization.save,
                          width: Constants.kSize128,
                          onButtonPress: state.isSubmittable
                              ? () {
                                  widget.onSaveAccount();
                                }
                              : null,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
            if (state.showLoader)
              ConstrainedBox(
                  constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.7),
                  child: CustomLoadingIndicator())
          ],
        ),
      );
    });
  }

  @override
  void dispose() {
    ifscCodeController?.dispose();
    bankNameController?.dispose();
    accountNumberController?.dispose();
    confirmAccountNumberController?.dispose();
    accountHolderNameController?.dispose();
    super.dispose();
  }
}
