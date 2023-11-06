import 'package:flutter/material.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';

class RadioButtonView extends StatefulWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function onRadioSelected;

  const RadioButtonView(this.subFilterCategory, this.onRadioSelected,
      {Key? key})
      : super(key: key);

  @override
  State<RadioButtonView> createState() => _RadioButtonViewState();
}

class _RadioButtonViewState extends State<RadioButtonView> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: widget.subFilterCategory?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              widget.subFilterCategory?[index]?.name ?? "",
              style: AppFonts.georamaRegular14,
            ),
            trailing: Radio<int>(
              value: index,
              activeColor: AppColors.secondaryBlue,
              groupValue: widget.subFilterCategory
                  ?.indexWhere((item) => item.isSelected),
              onChanged: (value) {
                _handleItemSelection(
                  index,
                );
              },
            ),
            onTap: () {
              //handleItemSelection(index);
            },
          );
        },
      ),
    );
  }

  void _handleItemSelection(int index) {
    for (int i = 0; i < widget.subFilterCategory!.length; i++) {
      widget.subFilterCategory?[i].isSelected = (i == index);
    }
    setState(() {
      widget.onRadioSelected(widget.subFilterCategory);
    });
  }
}
