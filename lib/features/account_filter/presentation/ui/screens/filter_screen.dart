import 'package:dartz/dartz_unsafe.dart';
import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/main_filter_view.dart';
import '../../../domain/entities/mainfiltercategory.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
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
  Function(int count) updateCounter;
  FilterScreen(this.updateCounter, {super.key});

  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int _currentSelectedMainIndex = 0;
  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
  late Future<List<MainFilterCategory>> futureListOfFilterData;
  late FilterBloc filteBloc;
  @override
  void initState() {
    filteBloc = BlocProvider.of<FilterBloc>(context);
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
             Container(
                height: Constants.kPadding26,
                child: const Expanded(
                    child: Center(
                        child: SizedBox(
                            height: 3,
                            width: 80,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                  color: AppColors.primaryBackgroundGrey),
                            ))))),
            Container(
              height: Constants.kPadding48,
              child: Row(
                children: [
                  const Expanded(
                      child: Center(
                          child: Text(
                    "Filter & Sort",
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
            Container(
              height: Constants.kSize1_2,
              width: double.infinity,
              child: const DecoratedBox(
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
            FilterBottomView(
              applyFilters: _applyFilter,
              clearAll: _clearAll,
              strApply: getTranslated(context, "apply"),
              strClearAll: getTranslated(context, "clear_all"),
            )
          ],
        ),
      ),
    );
  }

  Expanded _buildExpanded() {
    return Expanded(
      flex: 1,
      child: MainFilterView(widget.listOfFilterData!, (value) {
        setState(() {
          widget.listOfFilterData = value;
        });
      }, widget.updateCounter),
    );
  }

  void _clearAll() {
    widget.updateCounter(0);
    //call the api to get to refresh complete screen
    BlocProvider.of<FilterBloc>(context).add(ClearAllFilterDataEvent());
  }

  void _applyFilter() {
    Future.delayed(Duration.zero, () {
      Navigator.pop(context, widget.listOfFilterData);
    });

  }
}
