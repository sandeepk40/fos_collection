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

class DenominationWidget extends StatelessWidget {
  late List<DenominationEntity>? denominationList;
  Function(int,DenominationEntity) onValueChanged;
  Function(String) onDeletePressed;
  Function(String) onAddPressed;
  List<String> list = ["500", "200", "100", "50", "20", "10", "5", "2", "1"];

  DenominationWidget({super.key, required this.denominationList,
    required this.onValueChanged,
    required this.onDeletePressed,
  required this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Wrap(
        children:[
          Row(
            children: [
              Expanded(
                child: Padding(
                padding: const EdgeInsets.all(Constants.kPadding16),
                child: Text(
                  kDenominationDetails, style: AppFonts.georamaRegular14,),
        ),
              ),
            ],
          ),
          ListView.separated(
              shrinkWrap: true,
              physics: ScrollPhysics(),
            itemCount: denominationList!.length,
            itemBuilder: (context, index) {
              return _DenominationRow(key: ValueKey(index),
                index: index,
                denominationEntity: denominationList![index],
                 list: list,
                 onValueChanged: (idx,value){
                    onValueChanged(idx,value);
                  },
              onDeletePressed: (value){
                  onDeletePressed(value);
              },);
            },
            separatorBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(top: Constants.kPadding24,
                      left: Constants.kPadding16,
                      right: Constants.kPadding16,
                      bottom: Constants.kPadding16),
                  child: Row(
                    children: List.generate(1000~/10, (index) => Expanded(
                      child: Container(
                        color: index%2==0?Colors.transparent
                            :Colors.grey,
                        height: 1,
                      ),
                    )),
                  ),
                );
            },
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(Constants.kPadding8),
              child: TextButton(
                key: ValueKey("addNewDenominationItem"),
                onPressed: () {
                  onAddPressed(list[denominationList!.length]);
                },
                child: Text(
                  kPlusAdd,
                  style: TextStyle(
                      color: Colors.lightBlue,
                      fontFamily: AppFonts.georamaMedium12.fontFamily,
                      fontSize: AppFonts.georamaRegular16.fontSize),
                ),
              ),
            ),
          ),

        ]
      ),
    );
  }
}

class _DenominationRow extends StatefulWidget {
  DenominationEntity denominationEntity;
  Function(int,DenominationEntity) onValueChanged;
  Function(String) onDeletePressed;
  List<String> list;
  int index;
  _DenominationRow({super.key,
    required this.index,
    required this.denominationEntity,
    required this.onValueChanged,
    required this.onDeletePressed,
    required this.list});

  @override
  State<_DenominationRow> createState() => _DenominationRowState();
}

class _DenominationRowState extends State<_DenominationRow> {
  late TextEditingController totalAmountController;
  late TextEditingController amountController;
  List<String> list = ["500", "200", "100", "50", "20", "10", "5", "2", "1"];
  List<int> listValues = [500, 200, 100, 50, 20, 10, 5, 2, 1];

  @override
  void initState() {
    super.initState();
    totalAmountController = TextEditingController();
    amountController = TextEditingController();
    amountController.addListener(() {

            if(amountController.text.isNotEmpty) {
              int total = int.parse(amountController.text) * listValues[list.indexOf(widget.denominationEntity.value)];
              totalAmountController.text = "$total";
              widget.denominationEntity.total = total;
              widget.denominationEntity.value = list[widget.index];
              widget.denominationEntity.quantity = int.parse(amountController.text);
              widget.onValueChanged(widget.index,widget.denominationEntity);
            }
    });
    amountController.text = widget.denominationEntity.quantity.toString() == "0" ? "" :
    widget.denominationEntity.quantity.toString();
    totalAmountController.text = widget.denominationEntity.total.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 4,
                child: DropdownWidget(dropdownItems: list,
                    selectedItem: widget.denominationEntity.value,
                    labelText: kValue,
                    jsonKey: "fc_denomination",
                    isEditable: true,
                    onDropDownSelection: (value) {
                     if(value!=null) {
                       setState(() {
                         widget.denominationEntity.value = value!;
                       });
                     }
                    }),
              ),

              Expanded(
                flex: 4,
                child: OutlinedTextFieldWidgetV2(hintText: "",
                  labelText: kCount,
                  textEditingController: amountController,
                  keyBoardType: TextInputType.number,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 8, right: 8),
                child: IconButton(
                  key: ValueKey("k_delete_button"),
                  icon: Icon(
                    FOSIcons.delete,
                    size: Constants.kSize20,
                    color: Colors.black,
                    semanticLabel: "deleteButton",
                  ),
                  onPressed: () {
                    _onDeleteButtonPopup();
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: Constants.kSize40,),
          OutlinedTextFieldWidgetV2(hintText: "",
            labelText: kAmount,
            textEditingController: totalAmountController,
            editEnabled: false,
          ),
          SizedBox(height: Constants.kSize80,),

        ]);;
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
            widget.onDeletePressed.call(widget.denominationEntity.value);          },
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

