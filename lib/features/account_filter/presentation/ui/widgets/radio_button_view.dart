import 'package:flutter/material.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';

class RadioButtonView extends StatefulWidget {
  final List<SubCategoryEntity>? subfilterCategory;
  final Function onRadioSelected;

  const RadioButtonView(this.subfilterCategory, this.onRadioSelected,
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
        itemCount: widget.subfilterCategory?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              widget.subfilterCategory?[index]?.name ?? "",
              style: AppFonts.georamaRegular14,
            ),
            trailing: Radio<int>(
              value: index,
              activeColor: AppColors.secondaryBlue,
              groupValue: widget.subfilterCategory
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
    for (int i = 0; i < widget.subfilterCategory!.length; i++) {
      widget.subfilterCategory?[i].isSelected = (i == index);
    }
    // widget.subfilterCategory?.forEach((item) => item.isSelected = false);
    // widget.subfilterCategory?[index].isSelected = true;
    setState(() {
      widget.onRadioSelected(widget.subfilterCategory);
    });
  }
}
