import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/drodown_menu_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../nach_constants.dart";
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
      required this.onSubmitSuccess,required this.onSubmitFailure});

  @override
  State<AddContactBottomSheet> createState() => _AddContactBottomSheetState();
}

class _AddContactBottomSheetState extends State<AddContactBottomSheet> {
  TextEditingController ifscCodeController = TextEditingController();

  TextEditingController bankNameController = TextEditingController();

  TextEditingController accountNumberController = TextEditingController();

  TextEditingController confirmAccountNumberController =
      TextEditingController();

  TextEditingController accountHolderNameController = TextEditingController();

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
      accountHolderNameController.text = state.accountName;
      bankNameController.text = state.bankName;
      return Container(
        decoration: BoxDecoration(
            color: context.getColor(AppColor.primary_white),
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(Constants.kBorderRadius10),
                topLeft: Radius.circular(Constants.kBorderRadius10))),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                    left: Constants.kPadding16,
                    right: Constants.kPadding16),
                child: Column(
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
                              color:
                                  context.getColor(AppColor.primary_dark_grey),
                            ),
                            onPressed: () {
                              widget.clearDropDownValues();
                              Navigator.of(context).pop();
                            },
                          )
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                            bottom: Constants.kPadding20),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: Constants.kPadding8,
                              ),
                              child: DropdownMenuWidget(
                                  hintText: context.allocatedAccountLocalization
                                      .typeOfCustomer,
                                  isMandatory: true,
                                  selectedItem: state.customerType,
                                  errorIcon: FOSIcons.error_icon,
                                  errorText: kRequiredFieldMsg,
                                  dropdownItems: widget
                                          .borrowerCoBorrowersMap?.keys
                                          .toList() ??
                                      [],
                                  onSelected: (value) {
                                    widget.onSelectCustomerType(value);
                                  }),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding14),
                              child: OutlinedTextFieldWidgetV2(
                                padding: EdgeInsets.only(top: Constants.kSize6),
                                key: ValueKey("k_ifsc_code"),
                                hintText: "",
                                maxChars: 11,
                                maxLines: 1,
                                labelText: context
                                    .allocatedAccountLocalization.ifscCode,
                                textEditingController: ifscCodeController,
                                isMandatory: true,
                                isError: state.ifscCodeErrMessage.isNotEmpty,
                                helperText: state.ifscCodeErrMessage,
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
                                          ifscCodeController.text),
                                      child: Text(
                                        context.allocatedAccountLocalization
                                            .confirm,
                                        style: TextStyle(
                                          color: context.getColor(
                                              AppColor.secondary_blue),
                                        ),
                                      ),
                                    )),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding14),
                              child: OutlinedTextFieldWidgetV2(
                                padding: EdgeInsets.only(top: Constants.kSize6),
                                key: ValueKey("k_bank_name"),
                                hintText: "",
                                maxLines: 1,
                                labelText: context
                                    .allocatedAccountLocalization.bankName,
                                textEditingController: bankNameController,
                                isMandatory: true,
                                editEnabled: false,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding14),
                              child: OutlinedTextFieldWidgetV2(
                                padding: EdgeInsets.only(top: Constants.kSize6),
                                key: ValueKey("k_account_number"),
                                hintText: "",
                                isError:
                                    state.accountNumberErrMessage.isNotEmpty,
                                helperText: state.accountNumberErrMessage,
                                maxLines: 1,
                                labelText: context
                                    .allocatedAccountLocalization.accountNumber,
                                textEditingController: accountNumberController,
                                isMandatory: true,
                                obscureText: true,
                                obscuringCharacter: "X",
                                maxChars: 16,
                                keyBoardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                onChanged: (accountNumber) {
                                  widget.onChangeAccountNumber(accountNumber,
                                      confirmAccountNumberController.text);
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding14),
                              child: OutlinedTextFieldWidgetV2(
                                padding: EdgeInsets.only(top: Constants.kSize6),
                                key: ValueKey("k_confirm_account_number"),
                                hintText: "",
                                maxLines: 1,
                                maxChars: 16,
                                helperText:
                                    state.confirmAccountNumberErrMessage,
                                isError: state
                                    .confirmAccountNumberErrMessage.isNotEmpty,
                                keyBoardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                labelText: context.allocatedAccountLocalization
                                    .confirmAccountNumber,
                                textEditingController:
                                    confirmAccountNumberController,
                                isMandatory: true,
                                onChanged: (confirmAccountNumber) {
                                  widget.onChangeAccountNumber(
                                      accountNumberController.text,
                                      confirmAccountNumber);
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding14),
                              child: OutlinedTextFieldWidgetV2(
                                padding: EdgeInsets.only(top: Constants.kSize6),
                                key: ValueKey("k_account_holder_name"),
                                hintText: "",
                                maxLines: 1,
                                labelText: context.allocatedAccountLocalization
                                    .accountHolderName,
                                textEditingController:
                                    accountHolderNameController,
                                isMandatory: true,
                                editEnabled: false,
                                inputText: state.accountName,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding14),
                              child: DropdownMenuWidget(
                                  hintText: context
                                      .allocatedAccountLocalization.accountType,
                                  isMandatory: true,
                                  selectedItem: "",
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
                              title:
                                  context.allocatedAccountLocalization.cancel,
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
                    ),
                  ],
                ),
              ),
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
    super.dispose();
  }
}
