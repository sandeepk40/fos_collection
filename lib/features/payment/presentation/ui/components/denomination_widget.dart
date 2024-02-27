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
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../domain/entities/denomination_entity.dart";

class DenominationWidget extends StatelessWidget {
  late List<DenominationEntity>? denominationList;
  Function onValueChanged;
  Function(String) onDeletePressed;
  Function(String) onAddPressed;
  List<String> list = CommonUtils.getDenominationList();
  List<String> selectedValues = [];

  DenominationWidget(
      {super.key,
      required this.denominationList,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Wrap(children: [
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                    right: Constants.kPadding16,
                    left: Constants.kPadding16,
                    top: Constants.kPadding16),
                child: Text(
                  context.dispositionAndDepositionLocalization
                      .denominationDetailsText,
                  style: AppFonts.georamaRegular14,
                ),
              ),
            ),
          ],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemCount: denominationList!.length,
          itemBuilder: (context, index) {
            List<String> filterList = index != 0
                ? list.where((element) {
                    // Check if the element is not present in the transactionList
                    return denominationList?.any((denominationType) =>
                            denominationType.value == element) !=
                        true;
                  }).toList()
                : list;
            if (index != 0) {
              filterList.insert(
                  0, denominationList![denominationList!.length - 1].value);
            }
            return _DenominationRow(
              selectedValues:
                  denominationList?.map((e) => e.value).toList() ?? [],
              key: ValueKey(index),
              index: index,
              denominationEntity: denominationList![index],
              list: filterList,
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
        Padding(
          padding: const EdgeInsets.only(bottom: Constants.kSize16),
          child: Visibility(
            visible: (denominationList?.length ?? 0) < list.length,
            child: TextButton(
              key: ValueKey("addNewDenominationItem"),
              onPressed: () {
                List<String> filterList = list;
                denominationList!.forEach((element) {
                  filterList.remove(element.value);
                });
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
          ),
        ),
      ]),
    );
  }
}

class _DenominationRow extends StatefulWidget {
  DenominationEntity denominationEntity;
  Function onValueChanged;
  Function(String) onDeletePressed;
  List<String> list;
  int index;
  List<String> selectedValues;

  _DenominationRow(
      {super.key,
      required this.index,
      required this.denominationEntity,
      required this.onValueChanged,
      required this.onDeletePressed,
      required this.list,
      required this.selectedValues});

  @override
  State<_DenominationRow> createState() => _DenominationRowState();
}

class _DenominationRowState extends State<_DenominationRow> {
  late TextEditingController totalAmountController;
  late TextEditingController amountController;
  List<String> list =CommonUtils.getDenominationList();
  List<int> listValues =CommonUtils.getDenominationIntList();
  bool isDenominationEditable = true;
  List<String> denominationsList = [];

  @override
  void initState() {
    super.initState();
    totalAmountController = TextEditingController();
    amountController = TextEditingController();
    amountController.addListener(() {
      updateFieldValues();
    });
    amountController.text = widget.denominationEntity.quantity.toString() == "0"
        ? ""
        : widget.denominationEntity.quantity.toString();
    totalAmountController.text = widget.denominationEntity.total.toString();
    denominationsList.addAll(list);
    list.retainWhere((element) =>
        !(widget.selectedValues
            .any((selectedValue) => selectedValue == element)) ||
        element == widget.denominationEntity.value);
  }

  void updateFieldValues() {
    double total = (double.tryParse(amountController.text.isNotEmpty
                ? amountController.text
                : "0") ??
            0.0) *
        listValues[denominationsList.indexOf(widget.denominationEntity.value)];
    totalAmountController.text = "$total";
    widget.denominationEntity.total = total;
    widget.denominationEntity.quantity = int.parse(
        amountController.text.isNotEmpty ? amountController.text : "0");
    widget.onValueChanged.call();
  }

  @override
  void didUpdateWidget(covariant _DenominationRow oldWidget) {
    super.didUpdateWidget(oldWidget);

    isDenominationEditable = !(widget.selectedValues.any((selectedValue) =>
            selectedValue == widget.denominationEntity.value)) ||
        (widget.selectedValues.last == widget.denominationEntity.value &&
            widget.selectedValues.length > 1) ||
        widget.selectedValues.length == 1;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(children: [
      Row(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
            child: DropdownMenuWidget(
                hintText: isDenominationEditable ?
                    context.dispositionAndDepositionLocalization.valueText:
                kRupees + widget.denominationEntity.value,
                enable: isDenominationEditable,
                selectedItem: kRupees + widget.denominationEntity.value,
                errorIcon: FOSIcons.error_icon,
                errorText: kRequiredFieldMsg,
                dropdownItems: list,
                width: Constants.kSize160,
                onSelected: (String value) {
                  widget.denominationEntity.value = value;
                  updateFieldValues();
                }),
          ),
          Expanded(
            child: OutlinedTextFieldWidgetV2(
              padding: EdgeInsets.only(top: Constants.kSize6),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              key: ValueKey("k_denomination_count${widget.index}"),
              hintText: "",
              maxLines: 1,
              labelText: context.dispositionAndDepositionLocalization.countText,
              textEditingController: amountController,
              keyBoardType: TextInputType.number,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: Constants.kSize4),
            child: Center(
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
          ),
        ],
      ),
      SizedBox(
        height: Constants.kSize40,
      ),
      OutlinedTextFieldWidgetV2(
        hintText: "",
        labelText: context.collectionCommonLocalization.amountText,
        textEditingController: totalAmountController,
        editEnabled: false,
        prefixText: kRupees,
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
            widget.onDeletePressed.call(widget.denominationEntity.value);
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
