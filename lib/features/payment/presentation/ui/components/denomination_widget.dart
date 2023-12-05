import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import 'package:flutter/material.dart';

import "../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/denomination_entity.dart";

class DenominationWidget extends StatefulWidget {
  late List<DenominationEntity> denominationList;
  Function(int) onValueChanged;
  Function() onDeletePressed;

  DenominationWidget({super.key, required this.denominationList,
    required this.onValueChanged,
    required this.onDeletePressed});

  @override
  State<DenominationWidget> createState() => _DenominationWidgetState();
}

class _DenominationWidgetState extends State<DenominationWidget> {

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children:[
        Row(
          children: [
            Expanded(
              child: Padding(
              padding: const EdgeInsets.all(Constants.kPadding24),
              child: Text(
                kDenominationDetails, style: AppFonts.georamaRegular16,),
      ),
            ),
          ],
        ),
        ListView.builder(
            shrinkWrap: true,
          itemCount: widget.denominationList.length,
          itemBuilder: (context, index) {
            return _DenominationRow(key: ValueKey(index),
              denominationEntity: widget.denominationList[index],
               onValueChanged: (value){

                },
            onDeletePressed: (){

            },);
          }),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.all(Constants.kPadding8),
            child: TextButton(
              key: ValueKey("addNewDenominationItem"),
              onPressed: () {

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
        )
      ]
    );
  }
}
class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth = 9, dashSpace = 5, startX = 0;
    final paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _DenominationRow extends StatefulWidget {
  DenominationEntity denominationEntity;
  Function(int) onValueChanged;
  Function() onDeletePressed;
  _DenominationRow({super.key,
    required this.denominationEntity,
    required this.onValueChanged,
    required this.onDeletePressed});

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
              int total = int.parse(amountController.text) * listValues[widget.denominationEntity.valueIndex];
              totalAmountController.text = "$total";
            }
    });
    totalAmountController.text = "0";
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
                    selectedItem: list[widget.denominationEntity.valueIndex],
                    labelText: kValue,
                    jsonKey: "fc_denomination",
                    isEditable: true,
                    onDropDownSelection: (value) {
                      setState(() {

                      });
                    }),
              ),

              Expanded(
                flex: 4,
                child: OutlinedTextFieldWidgetV2(hintText: "",
                  labelText: kAmount,
                  textEditingController: amountController,
                  keyBoardType: TextInputType.number,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 8, right: 8),
                child: IconButton(
                  key: ValueKey("k_back_button"),
                  icon: Icon(
                    FOSIcons.delete,
                    size: Constants.kSize20,
                    color: Colors.black,
                    semanticLabel: "deleteButton",
                  ),
                  onPressed: () {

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
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: List.generate(1000~/10, (index) => Expanded(
                child: Container(
                  color: index%2==0?Colors.transparent
                      :Colors.grey,
                  height: 1,
                ),
              )),
            ),
          ),
        ]);;
  }
}

