import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:localization/localization.dart";
import "../../../../../core/components/drodown_menu_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../common/master_config.dart";
import "../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../domain/entities/transaction_type_entity.dart";

class TransactionWidget extends StatelessWidget {
  late List<TransactionType>? transactionList;
  Function onValueChanged;
  Function(String) onDeletePressed;
  Function(String) onAddPressed;
  String accountType;
  String subDispostion;
  RecordPtpEntity? recordPtpEntity;
/*  List<String> list = [
    "Installment amount",
    "AIC",
    "Legal charges",
    "Cheque return charges",
    "Vehicle release charges",
    "Cash handling charges",
    "Insurance",
    "Travel debt",
  ];
  List<String> insuranceList = ["MLS", "MAS", "Motor"];
  List<String> finOneList = [
    "Total overdue amount",
    "Insurance",
    "Travel debt"
  ];*/
  List<String> list =   MasterConfig.paymentDropdown.autoFinTransactionList;
  List<String> insuranceList = ["MLS", "MAS", "Motor"];
  List<String> finOneList = [
    "Total overdue amount",
    "Insurance",
    "Travel debt"
  ];
  TransactionWidget(
      {super.key,
      required this.accountType,
      required this.subDispostion,
      required this.transactionList,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.recordPtpEntity,
      required this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    if (!accountType.contains(kAutofin)) {
      list.clear();
      list.addAll(finOneList);
    }
    return SingleChildScrollView(
      child: Wrap(children: [
        ListView.separated(
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemCount: transactionList!.length,
          itemBuilder: (context, index) {
            List<String> filterList = index != 0
                ? list.where((element) {
                    // Check if the element is not present in the transactionList
                    return transactionList?.any((transactionType) =>
                            transactionType.name == element) !=
                        true;
                  }).toList()
                : list;
            if (index != 0) {
              filterList.insert(
                  0, transactionList![transactionList!.length - 1].name);
            }

            return _TransactionRow(
              // key: ValueKey(index),
              index: index,
              transactionTypeEntity: transactionList![index],
              insurancelist: insuranceList,
              list: filterList,
              subDispostion: subDispostion,
              recordPtpEntity: recordPtpEntity,
              isEditable: index == transactionList!.length - 1,
              onValueChanged: () {
                onValueChanged.call();
              },
              onDeletePressed: (value) {
                onDeletePressed(value);
              },
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.only(
                  top: Constants.kPadding24,
                  left: Constants.kPadding16,
                  right: Constants.kPadding16,
                  bottom: Constants.kPadding16),
              child: Row(
                children: List.generate(
                    1000 ~/ 10,
                    (index) => Expanded(
                          child: Container(
                            color: index % 2 == 0
                                ? Colors.transparent
                                : Colors.grey,
                            height: 1,
                          ),
                        )),
              ),
            );
          },
        ),
        (accountType.contains(kAutofin) &&
                    (transactionList?.length ?? 0) < list.length) &&
                !subDispostion.contains(kDynamicQR)
            ? Padding(
                padding: const EdgeInsets.only(bottom: Constants.kSize16),
                child: TextButton(
                  key: ValueKey("addNewDenominationItem"),
                  onPressed: () {
                    List<String> filterList = list;
                    for (var element in transactionList!) {
                      filterList.remove(element.name);
                    }
                    onAddPressed(filterList.first);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        FOSIcons.plus_icon,
                        size: Constants.kSize14,
                        color: context.getColor(AppColor.secondary_blue),
                      ),
                      Text(
                        "  ${context.dispositionAndDepositionLocalization.addText}",
                        style: AppFonts.georamaMedium14.copyWith(
                            color: context.getColor(AppColor.secondary_blue)),
                      ),
                      SizedBox(
                        width: Constants.kSize16,
                      )
                    ],
                  ),
                ),
              )
            : SizedBox(
                height: 0,
              ),
      ]),
    );
  }
}

class _TransactionRow extends StatefulWidget {
  TransactionType transactionTypeEntity;
  Function onValueChanged;
  Function(String) onDeletePressed;
  List<String> list;
  List<String> insurancelist;
  String subDispostion;
  RecordPtpEntity? recordPtpEntity;
  int index;
  bool isEditable;

  _TransactionRow(
      {super.key,
      required this.index,
      required this.transactionTypeEntity,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.insurancelist,
      required this.subDispostion,
      required this.recordPtpEntity,
      required this.isEditable,
      required this.list});

  @override
  State<_TransactionRow> createState() => _TransactionRowState();
}

class _TransactionRowState extends State<_TransactionRow> {
  late TextEditingController amountController;

  @override
  void initState() {
    super.initState();
    amountController = TextEditingController();
    amountController.text = "0";
    amountController.addListener(() {
      widget.transactionTypeEntity.value =
          double.tryParse(amountController.text) ?? 0.0;
      widget.onValueChanged.call();
    });
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (double.parse(
            amountController.text.isNotEmpty ? amountController.text : "0") !=
        widget.transactionTypeEntity.value) {
      amountController.text =
          widget.transactionTypeEntity.value.toStringAsFixed(0);
    }
    return Wrap(children: [
      if (widget.index > 0) ...{
        Row(children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                  left: Constants.kPadding16, right: Constants.kSize8),
              child: Text(
                "${context.dispositionAndDepositionLocalization.transactionTypeText} ${widget.index + 1}",
                style: AppFonts.georamaSemiBold16.copyWith(
                  color: context.getColor(AppColor.primary_dark_black),
                ),
              ),
            ),
          ),
          IconButton(
            key: ValueKey("k_delete_button"),
            icon: Icon(
              FOSIcons.delete,
              size: Constants.kSize18,
              color: Colors.blue,
              semanticLabel: "deleteButton",
            ),
            onPressed: () {
              _onDeleteButtonPopup();
            },
          ),
          GestureDetector(
            onTap: () {
              _onDeleteButtonPopup();
            },
            child: Padding(
              padding: EdgeInsets.only(right: Constants.kPadding24),
              child: Text(
                context.dispositionAndDepositionLocalization.deleteText,
                style: AppFonts.georamaMedium14.copyWith(
                  color: context.getColor(AppColor.secondary_blue),
                ),
              ),
            ),
          )
        ])
      } else
        SizedBox(
          width: 1,
        ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
        child: DropdownMenuWidget(
            hintText: context
                .dispositionAndDepositionLocalization.transactionTypeText,
            isMandatory: true,
            enable:
                (widget.subDispostion.contains(kDynamicQR) ? false : true) &&
                    widget.isEditable,
            selectedItem: widget.transactionTypeEntity.name,
            errorIcon: FOSIcons.error_icon,
            errorText: kRequiredFieldMsg,
            dropdownItems: widget.list,
            width: CommonUtils.getDropDownWidth(context),
            onSelected: (String value) {
              setState(() {
                if (value == kInsurance) {
                  widget.transactionTypeEntity.insurance = kMls;
                } else {
                  widget.transactionTypeEntity.insurance = "";
                }
                widget.transactionTypeEntity.name = value;
                amountController.text = _getAmount(value).round().toString();
              });
            }),
      ),
      widget.transactionTypeEntity.name.contains(kInsurance) == true
          ? Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  top: Constants.kPadding10),
              child: DropdownMenuWidget(
                  hintText: kTypeOfInsurance,
                  isMandatory: true,
                  selectedItem: widget.transactionTypeEntity.insurance !=
                              null &&
                          widget.transactionTypeEntity.insurance!.isNotEmpty
                      ? widget.transactionTypeEntity.insurance.toString()
                      : widget.insurancelist[
                          widget.transactionTypeEntity.insurance?.isNotEmpty ==
                                  true
                              ? widget.insurancelist.indexOf(
                                  widget.transactionTypeEntity.insurance ?? "")
                              : 0],
                  errorIcon: FOSIcons.error_icon,
                  errorText: kRequiredFieldMsg,
                  dropdownItems: widget.insurancelist,
                  width: CommonUtils.getDropDownWidth(context),
                  onSelected: (String value) {
                    setState(() {
                      widget.transactionTypeEntity.insurance = value;
                    });
                  }),
            )
          : SizedBox(
              height: 0,
            ),
      SizedBox(
        height: Constants.kSize40,
      ),
      OutlinedTextFieldWidgetV2(
        keyBoardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        hintText: "",
        prefixText: kRupees,
        labelText: context
            .dispositionAndDepositionLocalization.amountToBeCollectedText,
        textEditingController: amountController,
        isMandatory: true,
        isError: widget.transactionTypeEntity.transactionErrorMessage != null &&
            (widget.transactionTypeEntity.transactionErrorMessage?.isNotEmpty ??
                false),
        helperText: widget.transactionTypeEntity.transactionErrorMessage ?? "",
      ),
      SizedBox(
        height: Constants.kSize80,
      ),
    ]);
  }

  double _getAmount(String transactionType) {
    switch (transactionType) {
      case kInstallmentAmount:
        return widget.recordPtpEntity?.allocatedAccountEntity?.currentDemand ??
            0;
      case kAIC:
        return widget.recordPtpEntity?.allocatedAccountEntity?.aic ?? 0;
      case kLegalCharges:
        return widget.recordPtpEntity?.allocatedAccountEntity?.legalCharges ??
            0;
      case kChequeReturnCharges:
        return widget
                .recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ??
            0;
      case kCashHandlingCharges:
        return widget
                .recordPtpEntity?.allocatedAccountEntity?.cashHandlingCharges ??
            0;
      case kVehicleReleaseCharges:
        return widget.recordPtpEntity?.allocatedAccountEntity
                ?.vehicleReleaseCharges ??
            0;
      case kInsurance:
        return 0;
      case kTravelDebt:
        return 0;
      case kTotalOverdueAmount:
        return CommonUtils.computeTotalOverDueAmount(widget.recordPtpEntity);
      default:
        return 0;
    }
  }

  void _onDeleteButtonPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: context.dispositionAndDepositionLocalization.alertText,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.dispositionAndDepositionLocalization
                    .doYouWantToDeleteThisRecordText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            widget.onDeletePressed.call(widget.transactionTypeEntity.name);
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
