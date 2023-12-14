import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import 'package:flutter/material.dart';
import "package:localization/localization.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../domain/entities/denomination_entity.dart";
import "../../../domain/entities/transaction_type_entity.dart";

class TransactionWidget extends StatelessWidget {
  late List<TransactionType>? transactionList;
  Function(int, TransactionType) onValueChanged;
  Function(String) onDeletePressed;
  Function(String) onAddPressed;
  String accountType;
  List<String> list = [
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

  TransactionWidget(
      {super.key,
      required this.accountType,
      required this.transactionList,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Wrap(children: [
        ListView.separated(
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemCount: transactionList!.length,
          itemBuilder: (context, index) {
            return _TransactionRow(
              key: ValueKey(index),
              index: index,
              transactionTypeEntity: transactionList![index],
              insurancelist: insuranceList,
              list: list,
              onValueChanged: (idx, value) {
                onValueChanged(idx, value);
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
        (accountType.contains(kAutofin) && (transactionList?.length ?? 0)<list.length)? Padding(
          padding: const EdgeInsets.only(bottom: Constants.kSize16),
          child: TextButton(
            key: ValueKey("addNewDenominationItem"),
            onPressed: () {
              onAddPressed(list[transactionList!.length]);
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
                  "  ${kAdd}",
                  style: AppFonts.georamaMedium14.copyWith(
                      color: context.getColor(AppColor.secondary_blue)),
                ),
                SizedBox(width: Constants.kSize16,)
              ],
            ),
          ),
        ) : SizedBox(height: 0,),
      ]),
    );
  }
}

class _TransactionRow extends StatefulWidget {
  TransactionType transactionTypeEntity;
  Function(int, TransactionType) onValueChanged;
  Function(String) onDeletePressed;
  List<String> list;
  List<String> insurancelist;

  int index;
  _TransactionRow(
      {super.key,
      required this.index,
      required this.transactionTypeEntity,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.insurancelist,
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
      if (amountController.text.isNotEmpty) {
        widget.transactionTypeEntity.name = widget.list[widget.index];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(children: [
      if (widget.index > 0) ...{
        Row(children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: Constants.kPadding16, right: 8),
              child: Text(
                "${kTransactionType} ${widget.index + 1}",
                style: AppFonts.georamaSemiBold16.copyWith(
                  color: context.getColor(AppColor.secondary_blue),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: Constants.kPadding2, right: Constants.kPadding2),
            child: IconButton(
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
          ),
          GestureDetector(
            onTap: (){
              _onDeleteButtonPopup();
            },
            child:
          Padding(
            padding: EdgeInsets.only(top: 8, bottom: 8, right: Constants.kPadding24),
            child: Text(
              kAdd,
              style: AppFonts.georamaSemiBold16.copyWith(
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
      Expanded(
        flex: 4,
        child: DropdownWidget(
            dropdownItems: widget.list,
            selectedItem: widget.transactionTypeEntity.name,
            labelText: kTransactionType,
            jsonKey: "fc_denomination",
            isEditable: true,
            onDropDownSelection: (value) {
              if (value != null) {
                setState(() {
                  widget.transactionTypeEntity.name = value!;
                });
              }
            }),
      ),
      widget.transactionTypeEntity.name.contains("Insuran") == true
          ? DropdownWidget(
              dropdownItems: widget.insurancelist,
              selectedItem: widget.transactionTypeEntity.insurance ??
                  widget.insurancelist[widget.index],
              labelText: kTransactionType,
              jsonKey: "fc_denomination",
              isEditable: true,
              onDropDownSelection: (value) {
                if (value != null) {
                  setState(() {
                    widget.transactionTypeEntity.insurance = value!;
                  });
                }
              })
          : SizedBox(
              height: 0,
            ),
      SizedBox(
        height: Constants.kSize40,
      ),
      OutlinedTextFieldWidgetV2(
        hintText: "",
        labelText: kAmount,
        textEditingController: amountController,
        editEnabled: true,
        isMandatory: true,
      ),
      SizedBox(
        height: Constants.kSize80,
      ),
    ]);
    ;
  }

  void _onDeleteButtonPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: kAlert,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: kDoyouWantToDeleteRecord,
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