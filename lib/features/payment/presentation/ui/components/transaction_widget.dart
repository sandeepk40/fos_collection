import "package:collection/collection.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:localization/localization.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../common/user/user_info_imports.dart";
import "../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../domain/entities/collect_payment_add_dropdown_entity.dart";
import "../../../domain/entities/transaction_type_entity.dart";

class TransactionWidget extends StatelessWidget {
  final List<TransactionTypeData> transactionList;
  final Function onValueChanged;
  final Function(TransactionTypeData) onDeletePressed;
  final Function(AddTransactionListDropdownEntity) onAddPressed;
  final String accountType;
  final String subDispostion;
  final RecordPtpEntity? recordPtpEntity;
  final UserInfoEntity? userInfoEntity;
  final List<TransactionTypeData> list;
  final List<TransactionTypeData> finOneList;
  final List<TransactionTypeData> dueFinonetransactionList;
  final bool? isAddButtonVisible;

  TransactionWidget(
      {super.key,
      this.isAddButtonVisible,
      required this.accountType,
      required this.subDispostion,
      required this.transactionList,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.recordPtpEntity,
      required this.list,
      required this.finOneList,
      required this.onAddPressed,
      required this.dueFinonetransactionList,
      required this.userInfoEntity});

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      list.addAll(CommonUtils.getAutoFinTransactionList());
    }

    if (finOneList.isEmpty) {
      finOneList.addAll(CommonUtils.getFinOneTransactionList());
    }
    if (!accountType.contains(kAutofin)) {
      list.clear();
      list.addAll(finOneList);
    }

    if (accountType.contains(kFinnone) && transactionList.length >= 2) {
      list.clear();
      list.addAll(dueFinonetransactionList);
    }

    if ((accountType.contains(kAutofin)) &&
        (recordPtpEntity?.isAccountBadDebt ?? false)) {
      list.clear();
      list.addAll(CommonUtils.getAutoFinTransactioBadDebtList(
          transactionMode:
              recordPtpEntity?.selectSubDispositionEntity?.name ?? ""));
    }

    if ((accountType.contains(kAutofin)) &&
        (recordPtpEntity?.isAccountDisposalLoss ?? false)) {
      list.clear();
      list.addAll(CommonUtils.getAutoFinTransactionListForDisposalLoss(
          transactionMode:
              recordPtpEntity?.selectSubDispositionEntity?.name ?? ""));
    }

    return SingleChildScrollView(
      child: Wrap(children: [
        ListView.separated(
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemCount: transactionList.length,
          itemBuilder: (context, index) {
            List<TransactionTypeData> filterList = index != 0
                ? list.where((element) {
                    // Check if the element is not present in the transactionList
                    return transactionList.any((transactionType) =>
                            transactionType.name == element.name) !=
                        true;
                  }).toList()
                : list;
            if (index != 0) {
              filterList.insert(0, transactionList[transactionList.length - 1]);
            }

            return _TransactionRow(
              // key: ValueKey(index),
              index: index,
              transactionTypeEntity: transactionList[index],
              insurancelist: filterList,
              list: filterList,
              subDispostion: subDispostion,
              recordPtpEntity: recordPtpEntity,
              isEditable: index == transactionList.length - 1,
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
        (isAddButtonVisible ?? true)
            ? Padding(
                padding: const EdgeInsets.only(bottom: Constants.kSize16),
                child: TextButton(
                  key: ValueKey("addNewDenominationItem"),
                  onPressed: () {
                    List<TransactionTypeData> filterList = list;
                    for (var element in transactionList) {
                      filterList
                          .removeWhere((e) => e.name.startsWith(element.name));
                    }

                    TransactionTypeData temp = filterList.first;
                    temp.value = CommonUtils.getAmount(
                        transactionType: temp.name,
                        recordPtpEntity: recordPtpEntity!);

                    onAddPressed(AddTransactionListDropdownEntity(
                      listLength: list.length,
                      transactionListLenth: transactionList.length,
                      value: filterList.first,
                    ));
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
  final TransactionTypeData transactionTypeEntity;
  final Function onValueChanged;
  final Function(TransactionTypeData) onDeletePressed;
  final List<TransactionTypeData> list;
  final List<TransactionTypeData> insurancelist;
  final String subDispostion;
  final RecordPtpEntity? recordPtpEntity;
  final int index;
  final bool isEditable;

  _TransactionRow(
      {required this.index,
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
    initializeAmountController();
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void initializeAmountController() {
    amountController = TextEditingController();
    amountController.text = "0";
    amountController.addListener(() {
      widget.transactionTypeEntity.value =
          double.tryParse(amountController.text) ?? 0.0;
      widget.onValueChanged.call();
    });
  }

  List<String> getTransactionDropdownList(List<String> value) {
    if (value.isNotEmpty && value.contains(kAIC)) {
      value[value.indexWhere((element) => element == kAIC)] = kPenalCharges;
      return value;
    } else {
      return value;
    }
  }

  String getTransactionText(String value) {
    if (value == kAIC) {
      return kPenalCharges;
    }
    return value;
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
            hintText:
                (widget.subDispostion.contains(kDynamicQR) ? false : true) &&
                        widget.isEditable
                    ? context.dispositionAndDepositionLocalization
                        .transactionTypeText
                    : widget.transactionTypeEntity.name,
            isMandatory: true,
            enable:
                (widget.subDispostion.contains(kDynamicQR) ? false : true) &&
                    widget.isEditable,
            selectedItem: getTransactionText(widget.transactionTypeEntity.name),
            errorIcon: FOSIcons.error_icon,
            errorText: kRequiredFieldMsg,
            dropdownItems: getTransactionDropdownList(
                widget.list.map((e) => e.name).toList()),
            width: CommonUtils.getDropDownWidth(context),
            onSelected: (String value) {
              setState(() {
                if (value == kPenalCharges) {
                  value = kAIC;
                }
                TransactionTypeData? temp = widget.insurancelist
                    .firstWhereOrNull((e) => e.name.contains(value));
                if (temp != null) {
                  widget.transactionTypeEntity.name = temp.name;
                  widget.transactionTypeEntity.children = temp.children;
                  widget.transactionTypeEntity.selectedChildName =
                      widget.transactionTypeEntity.children?.first.name ?? "";
                }
                amountController.text = CommonUtils.getAmount(
                        transactionType: value,
                        recordPtpEntity: widget.recordPtpEntity!)
                    .round()
                    .toString();
              });
            }),
      ),
      widget.transactionTypeEntity.children?.isNotEmpty == true
          ? Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  top: Constants.kPadding10),
              child: DropdownMenuWidget(
                  hintText:
                      "$kTypeOfInsurance ${widget.transactionTypeEntity.name}",
                  isMandatory: true,
                  selectedItem: widget.transactionTypeEntity.selectedChildName
                              ?.isNotEmpty ==
                          true
                      ? widget.transactionTypeEntity.selectedChildName
                      : widget.transactionTypeEntity.children?.first.name,
                  errorIcon: FOSIcons.error_icon,
                  errorText: kRequiredFieldMsg,
                  dropdownItems: widget.transactionTypeEntity.children
                          ?.map((e) => e.name)
                          .toList() ??
                      [""],
                  width: CommonUtils.getDropDownWidth(context),
                  onSelected: (String value) {
                    setState(() {
                      widget.transactionTypeEntity.selectedChildName = value;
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
        isError:
            (widget.transactionTypeEntity.transactionErrorMessage?.isNotEmpty ??
                false),
        helperText: widget.transactionTypeEntity.transactionErrorMessage ?? "",
      ),
      SizedBox(
        height: Constants.kSize80,
      ),
    ]);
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
            widget.onDeletePressed.call(widget.transactionTypeEntity);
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
