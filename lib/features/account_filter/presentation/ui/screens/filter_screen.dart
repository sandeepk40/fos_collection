import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/mainfiltercategory.dart';
import '';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart';
import 'package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart';
import "package:localization/localization.dart";

import '../../bloc/filter_bloc.dart';
import '../widgets/filter_bottom_view.dart';
import '../widgets/filter_main_list_tile.dart';
import '../widgets/sub_filter_screen.dart';

enum SubFilterTypeEnum {
  checkBoxMultiSelectView,
  rangeView,
  radioSingleSelectView,
}

class FilterScreen extends StatefulWidget {
  List<MainFilterCategory>? listOfFilterData;

  FilterScreen({super.key});

  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int _currentSelectedMainIndex = 0;
  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
  late Future<List<MainFilterCategory>> futureListOfFilterData;

  @override
  void initState() {
    FilterBloc filteBloc = BlocProvider.of<FilterBloc>(context);
    filteBloc.add(FetchFilterDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Build called");
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: Constants.kPadding26,
              child: Expanded(
                    child: Center(
                      child: SizedBox(
                        height: 3,
                        width: 80,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: AppColors.primaryBackgroundGrey),
                        ))))

            ),
            SizedBox(
              height: Constants.kPadding48,
              child: Row(
                children: [
                  Expanded(
                      child: Center(
                          child: Text(
                    getTranslated(context, "filter_and_sort"),
                    style: AppFonts.georamaSemiBold16,
                  ))),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        color: AppColors.primaryBlack,
                      ))
                ],
              ),
            ),
            const SizedBox(
              height: Constants.kSize1_2,
              width: double.infinity,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.grey),
              ),
            ),
            BlocBuilder<FilterBloc, FilterState>(builder: (context, state) {
              if (state is FetchedFilterDataState) {
                widget.listOfFilterData = state.filterData;
                return _buildExpanded();
              }
              return const Expanded(
                  child: Align(
                      alignment: FractionalOffset.center,
                      child: CircularProgressIndicator(
                        color: AppColors.secondaryBlue,
                      )));
            }),
            const Padding(
              padding: EdgeInsets.only(left: 16.0, right: 16.0),
              child: SizedBox(
                height: 1,
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Colors.grey),
                ),
              ),
            ),
            FilterBottomView(applyFilters: _applyFilter, clearAll: _clearAll,
                strApply: getTranslated(context, "apply") , strClearAll: getTranslated(context, "clear_all"),)
          ],
        ),
      ),
    );
  }

  Expanded _buildExpanded() {
    return Expanded(
      flex: 1,
      child: Row(
        children: [
          Container(
            //left main filter container
            color: AppColors.primaryBackgroundGrey,
            width: 150,
            child: ListView.builder(
              itemCount: widget.listOfFilterData?.length ?? 0,
              itemBuilder: (context, index) {
                return FilterMainTileItem(
                  filterItem: widget.listOfFilterData?[index],
                  isSelected: _currentSelectedMainIndex == index,
                  onSelect: () {
                    widget.listOfFilterData?[_currentSelectedMainIndex]
                        .filterSelectedCount = widget
                            .listOfFilterData?[_currentSelectedMainIndex]
                            .subCategories
                            ?.where((item) => item.isSelected)
                            .length ??
                        0;
                    setState(() {
                      _currentSelectedMainIndex = index;
                      switch (_currentSelectedMainIndex) {
                        case 0:
                          viewTypeEnum =
                              SubFilterTypeEnum.checkBoxMultiSelectView;
                          break;
                        case 1:
                          viewTypeEnum =
                              SubFilterTypeEnum.checkBoxMultiSelectView;
                          break;
                        case 2:
                          viewTypeEnum =
                              SubFilterTypeEnum.radioSingleSelectView;
                      }
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(
            width: 0.5,
            height: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.grey),
            ),
          ),
          Expanded(
            // Right sublist container
            child: SubFilterWidget(
              viewTypeEnum,
              widget.listOfFilterData?[_currentSelectedMainIndex].subCategories,
              // widget.listOfFilterDataistOfFilterData?[_currentSelectedMainIndex].priceObj,
              // (List<SubFilterCategory> updatedData) {
              //   //onFilterModified
              //   //on Each selection and changes in filter the data gets updated in the modifiedFilterData.
              //  // widget.listOfFilterData?[_currentSelectedMainIndex]?.subCategories = updatedData;
              // },
            ),
          )
        ],
      ),
    );
  }

  void _clearAll() {
    //call the api to get to refresh complete screen
    BlocProvider.of<FilterBloc>(context).add(FetchFilterDataEvent());
  }

  void _applyFilter() {
    Navigator.pop(context, widget.listOfFilterData);
  }
}

