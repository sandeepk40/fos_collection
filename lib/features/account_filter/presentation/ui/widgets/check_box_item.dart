import 'package:flutter/material.dart';
import 'package:mfin/core/styles/app_styles.dart';
import 'package:mfin/feature/filter/domain/entities/mainfiltercategory.dart';

class CheckBoxItem extends StatefulWidget {
  List<SubFilterCategory>? subFilterCategory;
  Function onCheckedItem;

  CheckBoxItem(this.subFilterCategory,this.onCheckedItem,{Key? key}) : super(key: key);

  @override
  State<CheckBoxItem> createState() => _CheckBoxItemState();
}

class _CheckBoxItemState extends State<CheckBoxItem> {

  @override
  Widget build(BuildContext context) {
    List<SubFilterCategory>? subFilterItems = widget.subFilterCategory;
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: subFilterItems?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              subFilterItems?[index].name ?? "",
                style: AppStyles.regularTextStyle(),
            ),
            trailing: Checkbox(
              value: subFilterItems?[index].isSelected,
              //activeColor: AppColors.secondaryColor,

              onChanged: (value) {
                setState(() {
                  widget.onCheckedItem(index);
                });
              },
            ),
          );
        },
      ),
    );
  }
}
